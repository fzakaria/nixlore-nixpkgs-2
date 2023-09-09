From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] authelia: init at 4.37.5
Date: Sat, 09 Sep 2023 21:51:45 +0000
Message-ID: <180469.c1712648437@nixpkgs.nixlore.dev>
In-Reply-To: <180469@nixpkgs.nixlore.dev>
References: <180469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180469#issuecomment-1712648437
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we downgrade this to 4.31.0? Back then authelia had a `yarn.lock` and we could use `fetchYarnDeps` rather than vendor 16k lines.
