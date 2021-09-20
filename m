From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jackline: init
Date: Mon, 20 Sep 2021 04:11:18 +0000
Message-ID: <138576.rc711867483@nixpkgs.nixlore.dev>
In-Reply-To: <138576.patch.36ee7490fb9e@nixpkgs.nixlore.dev>
References: <138576@nixpkgs.nixlore.dev> <138576.patch.36ee7490fb9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138576#discussion_r711867483
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jackline.nix b/nixos/modules/services/misc/jackline.nix
> @@ -0,0 +1,82 @@
> [...]
> +      setuid = true;
> +      owner = "root";
> +      group = "root";
> +      source = "${pkgs.screen}/bin/screen";
> +    };
> +
> +    systemd.services.jackline = {
> +      description = "jackline, a minimalistic secure XMPP client in OCaml";

```suggestion
      description = "Jackline, a minimalistic secure XMPP client in OCaml";
```
