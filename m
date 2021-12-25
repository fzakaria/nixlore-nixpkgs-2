From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins: update
Date: Sat, 25 Dec 2021 18:46:11 +0000
Message-ID: <152047.rc775161639@nixpkgs.nixlore.dev>
In-Reply-To: <152047.patch.a11d10c6746d@nixpkgs.nixlore.dev>
References: <152047@nixpkgs.nixlore.dev> <152047.patch.a11d10c6746d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152047#discussion_r775161639
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
> @@ -7013,6 +7025,18 @@ final: prev:
> [...]
> +      owner = "vim-autoformat";
> +      repo = "vim-autoformat";
> +      rev = "bb11f30377985e45e2eecef570856d42dbabb8b0";
> +      sha256 = "1lx5lrb0hjijvwngvgsgchww70c1bgqf5qxj8lhvk11dvxn3k087";
> +    };
> +    meta.homepage = "https://github.com/vim-autoformat/vim-autoformat/";
> +  };
> +

this needs to be removed, as it's already defined
