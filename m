From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mmtc: init at 0.2.12
Date: Fri, 05 Feb 2021 22:10:08 +0000
Message-ID: <112070.rc571277902@nixpkgs.nixlore.dev>
In-Reply-To: <112070.patch.913130b33954@nixpkgs.nixlore.dev>
References: <112070@nixpkgs.nixlore.dev> <112070.patch.913130b33954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112070#discussion_r571277902
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mmtc/default.nix b/pkgs/applications/audio/mmtc/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    sha256 = "0hl98cfzlg2icfqgnpqasgrk6772wsraj78hd0k8slwa5i49n61i";
> +  };
> +
> +  cargoSha256 = "01a8nd9fvh6w556yx88z52xp9b1l9r1qfw8n8ql9bn1l3mf1lkns";
> +
> +  meta = with lib; {
> +    description =
> +      "Minimal mpd terminal client that aims to be simple yet highly configurable";

```suggestion
    description = "Minimal mpd terminal client that aims to be simple yet highly configurable";
```
