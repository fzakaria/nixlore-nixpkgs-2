From: "nbren12" <nbren12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tensorflow-bin_2: 2.2.0 -> 2.4.0
Date: Sun, 23 May 2021 02:54:24 +0000
Message-ID: <121998.rc637477625@nixpkgs.nixlore.dev>
In-Reply-To: <121998.rc635521202@nixpkgs.nixlore.dev>
References: <121998@nixpkgs.nixlore.dev> <121998.rc635521202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121998#discussion_r637477625
X-GitHub-Login: nbren12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/binary-hashes.nix b/pkgs/development/python-modules/tensorflow/binary-hashes.nix
> @@ -1,51 +1,39 @@
> [...]
> +  url = "https://storage.googleapis.com/tensorflow/mac/cpu/tensorflow-2.4.0-cp37-cp37m-macosx_10_14_x86_64.whl";
> +  sha256 = "1mgfyjgcwvx5jzawrpfnbch5sqw7kpnzp35rfxj22kwdsl28r47r";
> +};
> +mac_py_38_cpu = {
> +  url = "https://storage.googleapis.com/tensorflow/mac/cpu/tensorflow-2.4.0-cp38-cp38-macosx_10_14_x86_64.whl";
> +  sha256 = "034qh0nk786wxzma58179g086x479c3pd9vi8v8p26grs6f2fm0p";
>  };
>  }

Thanks! There are no 3.9 binary wheels in google's cloud bucket, so I did the latter.
