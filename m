From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crudini: 0.9.3 -> 0.9.4
Date: Tue, 29 Aug 2023 19:12:46 +0000
Message-ID: <252185.rc1309252826@nixpkgs.nixlore.dev>
In-Reply-To: <252185.rc1309249137@nixpkgs.nixlore.dev>
References: <252185@nixpkgs.nixlore.dev> <252185.rc1309249137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252185#discussion_r1309252826
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/crudini/default.nix b/pkgs/tools/misc/crudini/default.nix
> @@ -2,40 +2,47 @@
> [...]
>  
>    checkPhase = ''
>      runHook preCheck
>  
> -    pushd tests >/dev/null
> -    bash ./test.sh
> -    popd >/dev/null
> +    cd tests && ./test.sh

I see now why the pushd and popd were there. I restored them.
