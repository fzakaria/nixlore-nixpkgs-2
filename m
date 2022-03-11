From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netbox: init at 3.1.10
Date: Fri, 11 Mar 2022 22:56:31 +0000
Message-ID: <162624.rc825178191@nixpkgs.nixlore.dev>
In-Reply-To: <162624.patch.313b1dc9d02e@nixpkgs.nixlore.dev>
References: <162624@nixpkgs.nixlore.dev> <162624.patch.313b1dc9d02e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162624#discussion_r825178191
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/netbox/default.nix b/pkgs/servers/web-apps/netbox/default.nix
> @@ -0,0 +1,117 @@
> [...]
> +      tests = {
> +        inherit (nixosTests) netbox;
> +      };
> +    };
> +
> +    meta = with lib; {
> +      homepage = "https://github.com/netbox-community/netbox";
> +      description = "IP address management (IPAM) and data center infrastructure management (DCIM) tool.";

```suggestion
      description = "IP address management (IPAM) and data center infrastructure management (DCIM) tool";
```
