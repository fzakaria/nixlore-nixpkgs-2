From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tt-rss: 2021-06-21 -> 2022-08-01
Date: Mon, 01 Aug 2022 20:46:25 +0000
Message-ID: <184496.rc934906796@nixpkgs.nixlore.dev>
In-Reply-To: <184496.patch.41b1f5403e1f@nixpkgs.nixlore.dev>
References: <184496@nixpkgs.nixlore.dev> <184496.patch.41b1f5403e1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184496#discussion_r934906796
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -134,6 +134,8 @@ Use `configure.packages` instead.
>  
>  - Add udev rules for the Teensy family of microcontrollers.
>  
> +- The `tt-rss` service performs two database migrations when you first use its web UI after upgrade; consider backing up its database before starting.

```suggestion
- The `tt-rss` service will perform database migrations when first visiting the web UI after this upgrade. Consider backing up its database before updating.
```
