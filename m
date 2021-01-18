From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fcitx5-mozc: init at 2.26.4220.102
Date: Mon, 18 Jan 2021 11:38:34 +0000
Message-ID: <109735.rc559505272@nixpkgs.nixlore.dev>
In-Reply-To: <109735.patch.596e02c65552@nixpkgs.nixlore.dev>
References: <109735@nixpkgs.nixlore.dev> <109735.patch.596e02c65552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109735#discussion_r559505272
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-mozc.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-mozc.nix
> @@ -0,0 +1,119 @@
> [...]
> +  breakpad = fetchgit {
> +    url = "https://chromium.googlesource.com/breakpad/breakpad";
> +    rev = "216cea7bca53fa441a3ee0d0f5fd339a3a894224";
> +    sha256 = "0Zokz1tszcnvFV4jYRQYvpdXs6ZHIUv5QodKSQJJVdc=";
> +  };
> +
> +in clangStdenv.mkDerivation rec {
> +  name = "fcitx5-mozc-${version}";

```suggestion
  pname = "fcitx5-mozc";
```
