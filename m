From: "kenranunderscore" <kenranunderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] infra-arcana: init at 21.0.1
Date: Sat, 18 Jun 2022 07:29:35 +0000
Message-ID: <178069.c1159385022@nixpkgs.nixlore.dev>
In-Reply-To: <178069@nixpkgs.nixlore.dev>
References: <178069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178069#issuecomment-1159385022
X-GitHub-Login: kenranunderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found a way to do it without the huge patch. It's actually not hacky, mostly the same as before; the trick is using `make ia` instead of the default `make`, and then customizing `installPhase` instead of `postInstall`.
