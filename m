From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] beam-modules: add fetch-mix-deps
Date: Sun, 03 Jan 2021 12:23:13 +0000
Message-ID: <107440.rc550998769@nixpkgs.nixlore.dev>
In-Reply-To: <107440.rc550345360@nixpkgs.nixlore.dev>
References: <107440@nixpkgs.nixlore.dev> <107440.rc550345360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107440#discussion_r550998769
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/fetch-mix-deps.nix b/pkgs/development/beam-modules/fetch-mix-deps.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  configurePhase = ''
> +    mkdir -p $out/deps
> +    mkdir -p $out/.hex
> +    export HEX_HOME="$out/.hex";
> +    export MIX_HOME="$TEMPDIR/.mix";
> +    export MIX_DEPS_PATH="$out/deps";
> +  '';

Yes, I think we are talking about the same thing. If it is already checked by mix, then I guess there's no need to worry about it ^^
