From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netbox: init at 3.1.10
Date: Sat, 12 Mar 2022 16:21:59 +0000
Message-ID: <162624.rc825321175@nixpkgs.nixlore.dev>
In-Reply-To: <162624.patch.313b1dc9d02e@nixpkgs.nixlore.dev>
References: <162624@nixpkgs.nixlore.dev> <162624.patch.313b1dc9d02e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162624#discussion_r825321175
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/netbox/default.nix b/pkgs/servers/web-apps/netbox/default.nix
> @@ -0,0 +1,117 @@
> [...]
> +      };
> +    };
> +
> +    meta = with lib; {
> +      homepage = "https://github.com/netbox-community/netbox";
> +      description = "IP address management (IPAM) and data center infrastructure management (DCIM) tool";
> +      license = licenses.asl20;
> +      maintainers = with maintainers; [ n0emis ];

Please add me here: `raitobezarius` is my key in the attrset
