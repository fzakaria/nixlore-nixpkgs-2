From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_kuma,kuma-cp,kuma-dp,kuma-experimental,kumactl:?= =?utf-8?q?_1.8.1_=E2=86=92_2.3.1?=
Date: Sun, 20 Aug 2023 20:26:49 +0000
Message-ID: <246651.rc1299430847@nixpkgs.nixlore.dev>
In-Reply-To: <246651.patch.def20ba1ac02@nixpkgs.nixlore.dev>
References: <246651@nixpkgs.nixlore.dev> <246651.patch.def20ba1ac02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246651#discussion_r1299430847
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kuma/default.nix b/pkgs/applications/networking/cluster/kuma/default.nix
> @@ -9,27 +9,27 @@
> [...]
>      rev = version;
> -    sha256 = "sha256-hNfgiMX3aMb8yjXjFKz73MczOeJyOI3Tna/NRSJBSzs=";
> +    hash = "sha256-BayfHBTTqgc0ArD6ux9HOqaZy0GrEpqgDa7zHZtiG2I=";
>    };
>  
> +  vendorHash = "sha256-St+jGks7ojKrgecmN7UJ9FjGrmjtgEKsunSY+4itUyA=";
> +
>    doCheck = false;

can you please add a comment why the test is disabled?
