From: "onixie" <onixie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multus-cni: init at 3.7.1
Date: Tue, 11 May 2021 15:44:00 +0000
Message-ID: <122157.rc630300415@nixpkgs.nixlore.dev>
In-Reply-To: <122157.rc628795510@nixpkgs.nixlore.dev>
References: <122157@nixpkgs.nixlore.dev> <122157.rc628795510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122157#discussion_r630300415
X-GitHub-Login: onixie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/multus-cni/default.nix b/pkgs/applications/networking/cluster/multus-cni/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  ];
> +
> +  preInstall = ''
> +      mv $GOPATH/bin/cmd $GOPATH/bin/multus
> +  '';
> +
> +  vendorSha256 = null;
> +  doCheck = false;

Sure, comment added.
