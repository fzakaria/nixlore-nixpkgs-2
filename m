From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beauty-line-icon-theme: init at 0.0.1
Date: Thu, 04 Mar 2021 15:53:30 +0000
Message-ID: <114436.rc587588747@nixpkgs.nixlore.dev>
In-Reply-To: <114436.rc587458109@nixpkgs.nixlore.dev>
References: <114436@nixpkgs.nixlore.dev> <114436.rc587458109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114436#discussion_r587588747
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/beauty-line-icon-theme/default.nix b/pkgs/data/icons/beauty-line-icon-theme/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    name   = "${pname}-${version}";
> +    url    = "https://github.com/gvolpe/BeautyLine/releases/download/${version}/BeautyLine.tar.gz";
> +    sha256 = "0s9zpxh8s93awnkw30xnxmpnqsw6wx1fvyvjh33fs3r40vv7lxgg";
> +  };
> +
> +  nativeBuildInputs = [ gtk3 ];
> +
> +  propagatedBuildInputs = [ gnome-icon-theme hicolor-icon-theme ];

Awesome, thanks a lot for helping out, I added a comment :)
