From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fail2ban: 0.11.2 -> 1.0.2
Date: Wed, 15 Feb 2023 04:26:17 +0000
Message-ID: <203236.rc1106637011@nixpkgs.nixlore.dev>
In-Reply-To: <203236.rc1106577873@nixpkgs.nixlore.dev>
References: <203236@nixpkgs.nixlore.dev> <203236.rc1106577873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203236#discussion_r1106637011
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -95,6 +95,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - The EC2 image module previously detected and activated swap-formatted instance store devices and partitions in stage-1 (initramfs). This behaviour has been removed. Users relying on this should provide their own implementation.
>  
> +- `fail2ban` has been updated to 1.0.1, which has a few breaking changes ([changelog](https://github.com/fail2ban/fail2ban/blob/1.0.2/ChangeLog#ver-101-20220927---energy-equals-mass-times-the-speed-of-light-squared))

The update to 1.0.1 should also be mentioned somehow since that changelog is also relevant for a double-version-jump.
