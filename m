From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whatsapp-chat-exporter: init at 0.9.1
Date: Fri, 19 May 2023 13:22:54 +0000
Message-ID: <232720.rc1198953818@nixpkgs.nixlore.dev>
In-Reply-To: <232720.patch.a043fafe3dae@nixpkgs.nixlore.dev>
References: <232720@nixpkgs.nixlore.dev> <232720.patch.a043fafe3dae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232720#discussion_r1198953818
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/whatsapp-chat-exporter/default.nix b/pkgs/tools/misc/whatsapp-chat-exporter/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +, withCrypt14 ? false
> +, withCrypt15 ? false
> +}:
> +
> +let version = "0.9.1";
> +in python3Packages.buildPythonApplication {
> +  pname = "whatsapp-chat-exporter";
> +  inherit version;

```suggestion
  inherit version;
  format = "setuptools";
```
It would be better to set the format explicitly.
