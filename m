From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whatsapp-chat-exporter: init at 0.9.1
Date: Sun, 28 May 2023 17:48:31 +0000
Message-ID: <232720.rc1208612564@nixpkgs.nixlore.dev>
In-Reply-To: <232720.patch.a043fafe3dae@nixpkgs.nixlore.dev>
References: <232720@nixpkgs.nixlore.dev> <232720.patch.a043fafe3dae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232720#discussion_r1208612564
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/whatsapp-chat-exporter/default.nix b/pkgs/tools/misc/whatsapp-chat-exporter/default.nix
> @@ -0,0 +1,47 @@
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
python3Packages.buildPythonApplication rec {
  pname = "whatsapp-chat-exporter";
  version = "0.9.1";
```
