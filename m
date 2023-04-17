From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ivpn-ui: init at 3.10.14
Date: Mon, 17 Apr 2023 10:07:58 +0000
Message-ID: <226518.rc1168467421@nixpkgs.nixlore.dev>
In-Reply-To: <226518.patch.0683c927678c@nixpkgs.nixlore.dev>
References: <226518@nixpkgs.nixlore.dev> <226518.patch.0683c927678c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226518#discussion_r1168467421
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ivpn-ui/default.nix b/pkgs/tools/networking/ivpn-ui/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +
> +  desktopItem = makeDesktopItem {
> +    name = "IVPN";
> +    desktopName = "IVPN";
> +    comment = "UI interface for IVPN";
> +    genericName = "VPN client";
> +    exec = "ivpn-ui";
> +    icon = "ivpnicon.svg";

```suggestion
    icon = "ivpn";
```
