From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_kuma,kuma-cp,kuma-dp,kuma-experimental,kumactl:?= =?utf-8?q?_1.8.1_=E2=86=92_2.3.1?=
Date: Wed, 02 Aug 2023 20:12:43 +0000
Message-ID: <246651.rc1282373144@nixpkgs.nixlore.dev>
In-Reply-To: <246651.rc1281934017@nixpkgs.nixlore.dev>
References: <246651@nixpkgs.nixlore.dev> <246651.rc1281934017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246651#discussion_r1282373144
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kuma/default.nix b/pkgs/applications/networking/cluster/kuma/default.nix
> @@ -9,27 +9,27 @@
> [...]
>      owner = "kumahq";
>      repo = "kuma";
>      rev = version;
> -    sha256 = "sha256-hNfgiMX3aMb8yjXjFKz73MczOeJyOI3Tna/NRSJBSzs=";
> +    sha256 = "sha256-BayfHBTTqgc0ArD6ux9HOqaZy0GrEpqgDa7zHZtiG2I=";
>    };
>  
> +  vendorSha256 = "sha256-St+jGks7ojKrgecmN7UJ9FjGrmjtgEKsunSY+4itUyA=";

yep changed to hash and vendorHash
