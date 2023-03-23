From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/kubo: unmount on stop
Date: Thu, 23 Mar 2023 00:13:47 +0000
Message-ID: <213816.rc1145542531@nixpkgs.nixlore.dev>
In-Reply-To: <213816.patch.6086d8577737@nixpkgs.nixlore.dev>
References: <213816@nixpkgs.nixlore.dev> <213816.patch.6086d8577737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213816#discussion_r1145542531
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -255,6 +255,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>    On Xorg, the default cursor is upscaled.
>    Please see the documentation for the new option to decide if you want to keep it enabled.
>  
> +- `services.kubo` unmounts `ipfsMountDir` and `ipnsMountDir` even if it is killed uncleanly, when 'autoMount` is enabled.

```suggestion
- `services.kubo` now unmounts `ipfsMountDir` and `ipnsMountDir` even if it is killed unexpectedly when 'autoMount` is enabled.
```
