From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpa_supplicant: backport support for OWE
Date: Sun, 31 Jan 2021 22:56:12 +0000
Message-ID: <111498.rc567497921@nixpkgs.nixlore.dev>
In-Reply-To: <111498.patch.28f8b5f5f3f0@nixpkgs.nixlore.dev>
References: <111498@nixpkgs.nixlore.dev> <111498.patch.28f8b5f5f3f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111498#discussion_r567497921
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/wpa_supplicant/default.nix b/pkgs/os-specific/linux/wpa_supplicant/default.nix
> @@ -19,6 +19,11 @@ stdenv.mkDerivation rec {
>        url = "https://w1.fi/security/2019-7/0001-AP-Silently-ignore-management-frame-from-unexpected-.patch";
>        sha256 = "15xjyy7crb557wxpx898b5lnyblxghlij0xby5lmj9hpwwss34dz";
>      })
> +    (fetchpatch {
> +      name = "";

Can you set a name or add a comment why we want this patch?
