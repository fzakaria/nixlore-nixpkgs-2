From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_kuma,kuma-cp,kuma-dp,kuma-experimental,kumactl:?= =?utf-8?q?_1.8.1_=E2=86=92_2.3.1?=
Date: Wed, 02 Aug 2023 13:48:01 +0000
Message-ID: <246651.rc1281934182@nixpkgs.nixlore.dev>
In-Reply-To: <246651.patch.def20ba1ac02@nixpkgs.nixlore.dev>
References: <246651@nixpkgs.nixlore.dev> <246651.patch.def20ba1ac02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246651#discussion_r1281934182
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -844,6 +844,7 @@ mapAliases ({
>    kubei = kubeclarity; # Added 2023-05-20
>    kubeless = throw "kubeless is deprecated and archived by upstream"; # Added 2022-04-05
>    kubicorn = throw "kubicorn has been dropped due to the lack of maintenance from upstream since 2019"; # Added 2022-05-30
> +  kuma-prometheus-sd = throw "kuma-prometheus-sd has been depricated upstream"; # Added 2023-07-02

```suggestion
  kuma-prometheus-sd = throw "kuma-prometheus-sd has been deprecated upstream"; # Added 2023-07-02
```
