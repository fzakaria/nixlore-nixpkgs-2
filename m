From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Microsoft Intune
Date: Tue, 25 Apr 2023 08:54:37 +0000
Message-ID: <221628.rc1176214375@nixpkgs.nixlore.dev>
In-Reply-To: <221628@nixpkgs.nixlore.dev>
References: <221628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221628#discussion_r1176214375
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/microsoft-identity-broker/execstartpre.patch b/pkgs/tools/security/microsoft-identity-broker/execstartpre.patch
> @@ -0,0 +1,30 @@
> +diff --git a/lib/systemd/system/microsoft-identity-device-broker.service b/lib/systemd/system/microsoft-identity-device-broker.service
> +index 02e725f..019474f 100644
> +--- a/usr/lib/systemd/system/microsoft-identity-device-broker.service
> ++++ b/usr/lib/systemd/system/microsoft-identity-device-broker.service
> +@@ -15,10 +15,6 @@ RuntimeDirectoryMode=700
> + StateDirectoryMode=700

It is probably easier to fix this in the nixos modules
