From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fcitx5-mozc: init at 2.26.4220.102
Date: Mon, 18 Jan 2021 11:38:10 +0000
Message-ID: <109735.rc559505030@nixpkgs.nixlore.dev>
In-Reply-To: <109735.patch.596e02c65552@nixpkgs.nixlore.dev>
References: <109735@nixpkgs.nixlore.dev> <109735.patch.596e02c65552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109735#discussion_r559505030
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-mozc.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-mozc.nix
> @@ -0,0 +1,119 @@
> [...]
> +    repo = "abseil-cpp";
> +    rev = "20200923.2";
> +    sha256 = "G+wkaC4IPtyc/xCUyVFJOcHppPFU7KkhIHjv6uhVKGU=";
> +  };
> +  zipcode_rel = "202011";
> +  jigyosyo = fetchurl {
> +    url =
> +      "https://osdn.net/projects/ponsfoot-aur/storage/mozc/jigyosyo-${zipcode_rel}.zip";

```suggestion
    url = "https://osdn.net/projects/ponsfoot-aur/storage/mozc/jigyosyo-${zipcode_rel}.zip";
```
