From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tt-rss: 2021-06-21 -> 2022-08-01
Date: Mon, 01 Aug 2022 23:15:02 +0000
Message-ID: <184496.rc934985937@nixpkgs.nixlore.dev>
In-Reply-To: <184496.rc934906796@nixpkgs.nixlore.dev>
References: <184496@nixpkgs.nixlore.dev> <184496.rc934906796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184496#discussion_r934985937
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

> since it won't perform the migrations until you press Go in the UI

That was not obvious to me from your changelog entry. It sounded more like you must do it before upgrading your system or it is automatically done at startup or immediately when you open the first page in the browser.
