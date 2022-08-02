From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/sftpgo: init, nixos/tests/sftpgo: init
Date: Tue, 02 Aug 2022 14:47:42 +0000
Message-ID: <184586.rc935691115@nixpkgs.nixlore.dev>
In-Reply-To: <184586.rc934944200@nixpkgs.nixlore.dev>
References: <184586@nixpkgs.nixlore.dev> <184586.rc934944200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184586#discussion_r935691115
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/sftpgo.nix b/nixos/modules/services/web-apps/sftpgo.nix
> @@ -0,0 +1,370 @@
> [...]
> +        Which SFTPGo package to use.
> +      '';
> +    };
> +
> +    extraArgs = mkOption {
> +      type = with types; listOf str;
> +      default = [];
> +      description = mdDoc ''

we already have a note in the documentation that writing new docs as docbook is discouraged: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/development/option-declarations.section.md?plain=1#L58-L66. there's no note yet about docbook being disallowed because there's so much docbook left in nixpkgs. if you think there should be more or clearer docs please do tell, this should be communicated as clearly as possible.
