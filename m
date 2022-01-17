From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python39Packages.opensfm: init at 0.5.2
Date: Mon, 17 Jan 2022 19:19:08 +0000
Message-ID: <152957.rc786249769@nixpkgs.nixlore.dev>
In-Reply-To: <152957.rc786245367@nixpkgs.nixlore.dev>
References: <152957@nixpkgs.nixlore.dev> <152957.rc786245367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152957#discussion_r786249769
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opensfm/default.nix b/pkgs/development/python-modules/opensfm/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +, scipy
> +, sphinx
> +, matplotlib
> +, fpdf
> +}:
> +
> +let
> +  glog' = glog.overrideAttrs (attrs: attrs // {

Thanks! I will remove the whole glog thing, I was just testing a hypothesis...
