From: "CameronNemo" <CameronNemo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/envoy: init
Date: Mon, 04 Apr 2022 17:28:59 +0000
Message-ID: <166894.rc841981010@nixpkgs.nixlore.dev>
In-Reply-To: <166894.rc841127064@nixpkgs.nixlore.dev>
References: <166894@nixpkgs.nixlore.dev> <166894.rc841127064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166894#discussion_r841981010
X-GitHub-Login: CameronNemo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/envoy.nix b/nixos/tests/envoy.nix
> @@ -0,0 +1,36 @@
> [...]
> +  name = "envoy";
> +  meta = with pkgs.lib.maintainers; {
> +    maintainers = [ cameronnemo ];
> +  };
> +
> +  nodes.machine = { pkgs, ... }: {
> +    environment.systemPackages = [ ];
> +

done
