From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pythonImportsCheck` doesn't work with nonstandard `installPhase`
Date: Fri, 03 Jun 2022 05:32:23 +0000
Message-ID: <175227.c1145599860@nixpkgs.nixlore.dev>
In-Reply-To: <175227@nixpkgs.nixlore.dev>
References: <175227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175227#issuecomment-1145599860
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, we need a way to let phases depend on other phases. Basically we want 
```
export PYTHONPATH="$out/@pythonSitePackages@:$PYTHONPATH"
```
to be split out.
