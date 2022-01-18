From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] wg-netmanager: init at 0.3.6
Date: Tue, 18 Jan 2022 08:42:41 +0000
Message-ID: <155149.rc786522415@nixpkgs.nixlore.dev>
In-Reply-To: <155149.patch.ab9afe67f143@nixpkgs.nixlore.dev>
References: <155149@nixpkgs.nixlore.dev> <155149.patch.ab9afe67f143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155149#discussion_r786522415
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wg-netmanager/default.nix b/pkgs/tools/networking/wg-netmanager/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  passthru.tests = {
> +  };
> +
> +  meta = with lib; {
> +    description = "Wireguard network manager";
> +    longDescription = "Wireguard network manager, written in rust, simplifies the setup of wireguard nodes, identifies short connections between nodes residing in the same subnet, identifies unreachable aka dead nodes and maintains the routes between all nodes automatically. To achieve this, wireguard network manager needs to be running on each node.";
> +    homepage = "https://github.com/gin66/wg_netmanager";
> +    license = [ licenses.mit licenses.asl20 licenses.bsd3 licenses.mpl20 ];

```suggestion
    license = with licenses; [ mit asl20 bsd3 mpl20 ];
```
