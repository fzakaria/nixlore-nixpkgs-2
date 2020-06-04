From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] vimPlugins: add various plugins
Date: Thu, 04 Jun 2020 19:21:56 +0000
Message-ID: <89491.rc435496023@nixpkgs.nixlore.dev>
In-Reply-To: <89491.patch.b961519309f2@nixpkgs.nixlore.dev>
References: <89491@nixpkgs.nixlore.dev> <89491.patch.b961519309f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89491#discussion_r435496023
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
> @@ -605,12 +605,12 @@ let
> [...]
> +    version = "2020-06-04";
>      src = fetchFromGitHub {
>        owner = "fannheyward";
>        repo = "coc-rust-analyzer";
> -      rev = "95fe45bb82f88a5da5461a2925c7daac1ff24155";
> -      sha256 = "1zczdz07fmcd7i05bz99m3a90v1dnbf4mjbh1iha0h2kyj0fj0sd";
> +      rev = "acd5e7fca38dbc8ad8bfe9f187f1f4e6ee64ea88";
> +      sha256 = "14qyszmyzykibdkdv38cypc8gmhaz0301prirjbpf2gijryk922b";

I think there was a slight error with some of the git history with this bump,  the rev and sha256 are updated in the spirv addition.
