From: "Minion3665" <Minion3665@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] polymc,prismlauncher: replace PolyMC with PrismLauncher
Date: Tue, 18 Oct 2022 17:19:05 +0000
Message-ID: <196624.rc998511881@nixpkgs.nixlore.dev>
In-Reply-To: <196624.rc998508255@nixpkgs.nixlore.dev>
References: <196624@nixpkgs.nixlore.dev> <196624.rc998508255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196624#discussion_r998511881
X-GitHub-Login: Minion3665
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tomlplusplus/default.nix b/pkgs/development/libraries/tomlplusplus/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  nativeBuildInputs = [ meson ninja ];
> +
> +  meta = with lib;{
> +    homepage = "https://github.com/marzer/tomlplusplus";
> +    description = "Header-only TOML config file parser and serializer for C++17";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ Scrumplex ];

I mentioned this in the PR description: these are cherry-picked changes from #193038, which needs to be merged for this PR to work properly. I've picked them into this branch so that people can test properly, although I do not think this should be merged until I have dropped them from here and rebased onto a version of master that has them in
