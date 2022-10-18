From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igh-ethercat: init at 1.5
Date: Tue, 18 Oct 2022 18:58:41 +0000
Message-ID: <196556.rc998603486@nixpkgs.nixlore.dev>
In-Reply-To: <196556.patch.68f99e2c451f@nixpkgs.nixlore.dev>
References: <196556@nixpkgs.nixlore.dev> <196556.patch.68f99e2c451f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196556#discussion_r998603486
X-GitHub-Login: SuperSandro2000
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

```suggestion
+ETHERCAT_CONFIG=/etc/ethercat/ethercat.conf
```
