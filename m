From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] pytest-xprocess: 0.17.0 -> 0.17.1
Date: Tue, 09 Mar 2021 13:42:53 +0000
Message-ID: <115521.c793915379@nixpkgs.nixlore.dev>
In-Reply-To: <115521@nixpkgs.nixlore.dev>
References: <115521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115521#issuecomment-793915379
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 You should keep your fix, because looking more carefully I think Werkzeug's testsuite only uses `pytest-timeout`, not `pytest-xprocess`, so I don't think my patch would help much. But this is breaking `staging-next` evaluation, so I think your fix should land there too? I don't know the procedure, to be honest.
