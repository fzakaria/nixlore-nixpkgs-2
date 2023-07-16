From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Sun, 16 Jul 2023 11:55:55 +0000
Message-ID: <224881.rc1264669836@nixpkgs.nixlore.dev>
In-Reply-To: <224881.rc1257499680@nixpkgs.nixlore.dev>
References: <224881@nixpkgs.nixlore.dev> <224881.rc1257499680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224881#discussion_r1264669836
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pihole/0002-Patch-and-remove-unsupported-commands.patch b/pkgs/tools/networking/pihole/0002-Patch-and-remove-unsupported-commands.patch
> @@ -0,0 +1,290 @@
> +From 7264446f3c15712323c2915c31a74fe97913781d Mon Sep 17 00:00:00 2001
> +From: williamvds <william@williamvds.me>
> +Date: Sat, 1 Apr 2023 19:17:19 +0100
> +Subject: [PATCH 2/3] Patch and remove unsupported commands
> +
> +Don't rely on sourcing the install script. Copy the required functions
> +(valid_ip and valid_ip6) to the script that needs it.

It was to avoid packaging the install script, which felt wrong. I've added it and trimmed down the patches significantly
