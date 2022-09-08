From: "jcs090218" <jcs090218@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacsPackages.yes-no: init at 2017-10-01
Date: Thu, 08 Sep 2022 06:07:00 +0000
Message-ID: <190159.rc965536029@nixpkgs.nixlore.dev>
In-Reply-To: <190159.rc965452148@nixpkgs.nixlore.dev>
References: <190159@nixpkgs.nixlore.dev> <190159.rc965452148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190159#discussion_r965536029
X-GitHub-Login: jcs090218
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
> @@ -232,6 +232,8 @@
>    tree-sitter-langs = callPackage ./tree-sitter-langs { final = self; };
>    tsc = callPackage ./tsc { };
>  
> +  yes-no = callPackage ./yes-no { };

I'm still using this package, and it doesn't break in any newer version of Emacs (I'm using snapshot `29.0.50`).

From your concern, I have set myself as the maintainer. I would keep an eye on this package if it does somehow break in the future. On the other hand, we can always place the fixed (update to date) version somewhere and replace the current `emacsmirror` version.
