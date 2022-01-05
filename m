From: "sei40kr" <sei40kr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-history-search-multi-word: init at unstable-2021-11-13
Date: Wed, 05 Jan 2022 18:19:19 +0000
Message-ID: <153623.rc779039217@nixpkgs.nixlore.dev>
In-Reply-To: <153623.patch.769340d3c0ed@nixpkgs.nixlore.dev>
References: <153623@nixpkgs.nixlore.dev> <153623.patch.769340d3c0ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153623#discussion_r779039217
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-history-search-multi-word/default.nix b/pkgs/shells/zsh/zsh-history-search-multi-word/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    plugindir="$out/share/zsh/${pname}"
> +
> +    mkdir -p "$plugindir"
> +    cp -r -- history-* hsmw-* "$plugindir"/
> +  '';
> +
> +  meta = with lib; {
> +    description = "Multi-word, syntax highlighted history searching for Zsh";

The description is from `zdharma/history-search-multi-word` repo, which had been deleted.
