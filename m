From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hck: 0.6.3 -> 0.6.4
Date: Sun, 19 Sep 2021 18:04:11 +0000
Message-ID: <138539.c922513272@nixpkgs.nixlore.dev>
In-Reply-To: <138539@nixpkgs.nixlore.dev>
References: <138539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138539#issuecomment-922513272
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds for me. Smoke test passes:
````
:; echo '1,2.3' | hck -d '[.,]' -f 3
3
````
