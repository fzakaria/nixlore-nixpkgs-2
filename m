From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sogo: Add support for SMTP-STARTTLS/SMTP-SSL
Date: Wed, 03 Jun 2020 08:23:32 +0000
Message-ID: <89390.rc434393766@nixpkgs.nixlore.dev>
In-Reply-To: <89390.patch.fd6fbf408d1b@nixpkgs.nixlore.dev>
References: <89390@nixpkgs.nixlore.dev> <89390.patch.fd6fbf408d1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89390#discussion_r434393766
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/sogo/default.nix b/pkgs/servers/web-apps/sogo/default.nix
> @@ -20,6 +20,10 @@
>        url = "https://sources.debian.org/data/main/s/sogo/4.3.0-1/debian/patches/0005-Remove-build-date.patch";
>        sha256 = "0lrh3bkfj3r0brahfkyb0g7zx7r2jjd5cxzjl43nqla0fs09wsh8";
>      })
> +    (fetchpatch {
> +      url = "https://github.com/inverse-inc/sogo/pull/274.diff";

https://github.com/inverse-inc/sogo/commit/b53d1254d99d2dfee7a0fb1c0f940b28993df50d.patch
