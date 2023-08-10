From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacs: update to 29.1
Date: Thu, 10 Aug 2023 11:14:11 +0000
Message-ID: <247357.rc1289967536@nixpkgs.nixlore.dev>
In-Reply-To: <247357.rc1289936460@nixpkgs.nixlore.dev>
References: <247357@nixpkgs.nixlore.dev> <247357.rc1289936460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247357#discussion_r1289967536
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
> @@ -34,55 +35,76 @@ let
> [...]
> +
> +  macportMetaFor = version: rev: {
> +    homepage = "https://bitbucket.org/mituharu/emacs-mac/";
> +    description = (mainlineMetaFor version).description + " - macport variant";
> +    longDescription = (mainlineMetaFor version).longDescription + ''
> +
> +      This release is built from Mitsuharu Yamamoto's patched source code
> +      tailored for MacOS X.

Not really. It's just that Apple doesn't really use the term OSX anymore and it's also simply not version 10 anymore (OSXIII would sound kinda stupid).

I don't think we need to discuss this however.
