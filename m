From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Thu, 24 Jun 2021 04:56:51 +0000
Message-ID: <127736.c867333974@nixpkgs.nixlore.dev>
In-Reply-To: <127736@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#issuecomment-867333974
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying the following
```
declare -a preFixHooks
```
adding this early in setup.sh to see if it works

I'm also trying checking for array inclusion with 
```
    # check if $pkgs is in the array referenced by var
    if [[ "${var}[*]" = *" $pkg "* ]]; then
        return 0
    fi
```
it seems a little more readable, but I'm no bash expert.
