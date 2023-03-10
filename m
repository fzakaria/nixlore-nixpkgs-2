From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geogram: init at 1.8.3
Date: Fri, 10 Mar 2023 10:35:36 +0000
Message-ID: <215728.rc1132211654@nixpkgs.nixlore.dev>
In-Reply-To: <215728.patch.50c361e06484@nixpkgs.nixlore.dev>
References: <215728@nixpkgs.nixlore.dev> <215728.patch.50c361e06484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215728#discussion_r1132211654
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/geogram/default.nix b/pkgs/development/libraries/geogram/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +
> +    build/tests/runpybot.sh --include=smoke tests
> +    cd build
> +
> +    runHook postCheck
> +  '';
> +
> +  meta = {

```suggestion
  meta = with lib; {
```

i think this is more elegant
