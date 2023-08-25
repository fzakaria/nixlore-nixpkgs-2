From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] citron: init at 0.15.0
Date: Fri, 25 Aug 2023 12:43:37 +0000
Message-ID: <250939.rc1305612617@nixpkgs.nixlore.dev>
In-Reply-To: <250939.rc1305594972@nixpkgs.nixlore.dev>
References: <250939@nixpkgs.nixlore.dev> <250939.rc1305594972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250939#discussion_r1305612617
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/citron/default.nix b/pkgs/tools/misc/citron/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  postInstall = ''
> +    installManPage doc/citron.1
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://git.sr.ht/~grtcdr/citron";
> +    description = "system data via on-demand notifications";

Docs are a bit ambiguous on the first letter capitalisation in the description string:
https://nixos.org/manual/nixpkgs/stable/#var-meta-description

> description
> A short (one-line) description of the package. This is shown by nix-env -q --description and also on the Nixpkgs release pages.
>
>Don’t include a period at the end. Don’t include newline characters. Capitalise the first character. For brevity, don’t repeat > the name of package — just describe what it does.
>
> Wrong: "libpng is a library that allows you to decode PNG images."
> 
> Right: "A library for decoding PNG images"

I agree that it makes not much sense to start with a capital letter if it supposed to NOT be a sentence.
