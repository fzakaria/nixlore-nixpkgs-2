From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twingate: 1.0.60 -> 1.0.82
Date: Thu, 15 Jun 2023 13:32:57 +0000
Message-ID: <237847.rc1231024453@nixpkgs.nixlore.dev>
In-Reply-To: <237847.patch.932b4f077286@nixpkgs.nixlore.dev>
References: <237847@nixpkgs.nixlore.dev> <237847.patch.932b4f077286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237847#discussion_r1231024453
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/twingate/default.nix b/pkgs/applications/networking/twingate/default.nix
> @@ -12,11 +12,11 @@
> [...]
>    pname = "twingate";
> -  version = "1.0.60";
> +  version = "1.0.82+83881";
>  
>    src = fetchurl {
> -    url = "https://binaries.twingate.com/client/linux/DEB/${version}/twingate-amd64.deb";
> -    sha256 = "b308c422af8a33ecd58e21a10a72c353351a189df67006e38d1ec029a93d5678";
> +    url = "https://binaries.twingate.com/client/linux/DEB/x86_64/${version}/twingate-amd64.deb";

We should set meta.platforms to x86_64-linux
