From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS-rebuild now copies entire build closure when targeting remote hosts
Date: Fri, 11 Jun 2021 16:34:40 +0000
Message-ID: <126525.c859703333@nixpkgs.nixlore.dev>
In-Reply-To: <126525@nixpkgs.nixlore.dev>
References: <126525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126525#issuecomment-859703333
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess I'm missing something. With the previous behaviour, it was not possible to build remotely, so you had to do `--build-host localhost --target-host remote.host`. If you give the same params now, it will only copy the out paths, not the derivations. 

(And to clarify: it's not that important to me, but I always like to know what I could have done better.)
