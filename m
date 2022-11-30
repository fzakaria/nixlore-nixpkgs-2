From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aesmd: allow to customize quote provider library, init sgx-azure-dcap-client at 1.11.2
Date: Wed, 30 Nov 2022 08:32:44 +0000
Message-ID: <203449.rc1035668289@nixpkgs.nixlore.dev>
In-Reply-To: <203449.patch.dbff3c22c156@nixpkgs.nixlore.dev>
References: <203449@nixpkgs.nixlore.dev> <203449.patch.dbff3c22c156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203449#discussion_r1035668289
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/aesmd.nix b/nixos/modules/services/security/aesmd.nix
> @@ -83,7 +89,6 @@ in
>          storeAesmFolder = "${sgx-psw}/aesm";
>          # Hardcoded path AESM_DATA_FOLDER in psw/ae/aesm_service/source/oal/linux/aesm_util.cpp
>          aesmDataFolder = "/var/opt/aesmd/data";
> -        aesmStateDirSystemd = "%S/aesmd";

this was unused?
