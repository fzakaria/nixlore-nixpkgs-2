From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: provision a systemd-coredump user
Date: Fri, 30 Jul 2021 17:23:54 +0000
Message-ID: <131948.rc680107522@nixpkgs.nixlore.dev>
In-Reply-To: <131948.patch.72934892883e@nixpkgs.nixlore.dev>
References: <131948@nixpkgs.nixlore.dev> <131948.patch.72934892883e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131948#discussion_r680107522
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -187,6 +187,7 @@ in
>        #seeks = 148; # removed 2020-06-21
>        prosody = 149;
>        i2pd = 150;
> +      systemd-coredump = 151;

What was uid 151 before?
