From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Mon, 20 Nov 2023 14:46:23 +0000
Message-ID: <257525.rc1399309172@nixpkgs.nixlore.dev>
In-Reply-To: <257525.patch.27493b4d49b6@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev> <257525.patch.27493b4d49b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#discussion_r1399309172
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/clevis.md b/nixos/modules/system/boot/clevis.md
> @@ -0,0 +1,51 @@
> [...]
> +```
> +echo hi | clevis encrypt tang '{"url": "http://tang.local"}' > hi.jwe
> +```
> +
> +3) Shamir Secret Sharing
> +
> +
> +Using Shamir's Secret Sharing (sss), secrets are pinned using a combination of the two precedent policies. For example:

Precedent => preceding. A precedent is a previous ruling or judgement that is treated as binding (in law); preceding means to come before. 

Perhaps here link to https://en.wikipedia.org/wiki/Shamir%27s_secret_sharing.
