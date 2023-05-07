From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] kbld: init at 0.37.0
Date: Sun, 07 May 2023 18:00:05 +0000
Message-ID: <230187.rc1186892036@nixpkgs.nixlore.dev>
In-Reply-To: <230187@nixpkgs.nixlore.dev>
References: <230187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230187#discussion_r1186892036
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kbld/default.nix b/pkgs/development/tools/kbld/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  passthru.tests.version = testers.testVersion {
> +    package = kbld;
> +  };
> +
> +  meta = with lib; {
> +    description = "kbld seamlessly incorporates image building and image pushing into your development and deployment workflows";

```suggestion
    description = "Seamlessly incorporate image building and image pushing into your development and deployment workflows";
```
From <https://nixos.org/manual/nixpkgs/stable/#var-meta-description>:

>
> A short (one-line) description of the package. This is shown by `nix-env -q --description` and also on the Nixpkgs release pages.
>
> Don't include a period at the end. Don't include newline characters. Capitalise the first character. For brevity, don't repeat the name of package --- just describe what it does.
>
> Wrong: `"libpng is a library that allows you to decode PNG images."`
>
> Right: `"A library for decoding PNG images"`
