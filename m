From: "simonkampe" <simonkampe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igh-ethercat: init at 1.5
Date: Fri, 21 Oct 2022 06:05:58 +0000
Message-ID: <196556.rc1001400906@nixpkgs.nixlore.dev>
In-Reply-To: <196556.rc998603486@nixpkgs.nixlore.dev>
References: <196556@nixpkgs.nixlore.dev> <196556.rc998603486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196556#discussion_r1001400906
X-GitHub-Login: simonkampe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/igh-ethercat-master/ethercatctl.in.patch b/pkgs/os-specific/linux/igh-ethercat-master/ethercatctl.in.patch
> @@ -0,0 +1,29 @@
> [...]
> ++IP=/run/current-system/sw/bin/ip
> + 
> + ETHERCAT=@bindir@/ethercat
> + 
> + #------------------------------------------------------------------------------
> + 
> +-ETHERCAT_CONFIG=@sysconfdir@/ethercat.conf
> ++ETHERCAT_CONFIG=/etc/ethercat.conf

Fixed
