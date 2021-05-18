From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyPackages.ruby-libvirt: fix build with ruby 3.x
Date: Tue, 18 May 2021 08:47:16 +0000
Message-ID: <123445.rc634175271@nixpkgs.nixlore.dev>
In-Reply-To: <123445@nixpkgs.nixlore.dev>
References: <123445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123445#discussion_r634175271
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ruby-packages.nix b/pkgs/top-level/ruby-packages.nix
> @@ -2202,6 +2202,14 @@
>        type = "gem";
>      };
>      version = "0.7.1";
> +    dontBuild = false;
> +    postPatch = ''
> +      # https://gitlab.com/libvirt/libvirt-ruby/-/commit/43543991832c9623c00395092bcfb9e178243ba4

Please fetchpatch the commit instead.
