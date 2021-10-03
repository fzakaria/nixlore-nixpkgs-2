From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/doc: clean up defaults and examples
Date: Sun, 03 Oct 2021 12:42:10 +0000
Message-ID: <136909.rc720823238@nixpkgs.nixlore.dev>
In-Reply-To: <136909.patch.2ddc335e6f32@nixpkgs.nixlore.dev>
References: <136909@nixpkgs.nixlore.dev> <136909.patch.2ddc335e6f32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136909#discussion_r720823238
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/jupyter/default.nix b/nixos/modules/services/development/jupyter/default.nix
> @@ -105,10 +106,7 @@ in {
>            "open('/path/secret_file', 'r', encoding='utf8').read().strip()"
>          It will be interpreted at the end of the notebookConfig.
>        '';
> -      example = [
> -        "'sha1:1b961dc713fb:88483270a63e57d18d43cf337e629539de1436ba'"
> -        "open('/path/secret_file', 'r', encoding='utf8').read().strip()"

This should be added to the `description`.
Too bad we don't have real support for multiple examples.
