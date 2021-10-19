From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-autocomplete: init at 21.09.22
Date: Tue, 19 Oct 2021 11:43:29 +0000
Message-ID: <142186.rc731775467@nixpkgs.nixlore.dev>
In-Reply-To: <142186.patch.536f7a87111a@nixpkgs.nixlore.dev>
References: <142186@nixpkgs.nixlore.dev> <142186.patch.536f7a87111a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142186#discussion_r731775467
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-autocomplete/default.nix b/pkgs/shells/zsh/zsh-autocomplete/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  installPhase = ''
> +    install -D zsh-autocomplete.plugin.zsh $out/share/zsh-autocomplete/zsh-autocomplete.plugin.zsh
> +    cp -R scripts $out/share/zsh-autocomplete/scripts
> +    cp -R functions $out/share/zsh-autocomplete/functions
> +  '';
> +
> +  meta = with lib; {
> +    description = "Real-time type-ahead completion for Zsh. Asynchronous find-as-you-type autocompletion.";

`[x] Fits CONTRIBUTING.md.` is untrue



* `meta.description` should:
  * Not have a period at the end.

https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes
