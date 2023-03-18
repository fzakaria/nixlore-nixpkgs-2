From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ramfetch: init at 1.1.0
Date: Sat, 18 Mar 2023 08:18:03 +0000
Message-ID: <221289.rc1140966751@nixpkgs.nixlore.dev>
In-Reply-To: <221289.r1346949023@nixpkgs.nixlore.dev>
References: <221289@nixpkgs.nixlore.dev> <221289.r1346949023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221289#discussion_r1140966751
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -59,6 +59,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - [v2rayA](https://v2raya.org), a Linux web GUI client of Project V which supports V2Ray, Xray, SS, SSR, Trojan and Pingtunnel. Available as [services.v2raya](options.html#opt-services.v2raya.enable).
>  
> +- [ramfetch](https://codeberg.org/o69mar/ramfetch), a "fetch" tool which displays memory info using /proc/meminfo.

This is a new **package**, not a new **NixOS module**.  No need to add a release note.
