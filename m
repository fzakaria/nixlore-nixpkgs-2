From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torchaudio-bin: init at 0.9.1
Date: Thu, 11 Nov 2021 16:52:19 +0000
Message-ID: <139798.rc747663620@nixpkgs.nixlore.dev>
In-Reply-To: <139798.patch.a4db12d4b503@nixpkgs.nixlore.dev>
References: <139798@nixpkgs.nixlore.dev> <139798.patch.a4db12d4b503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139798#discussion_r747663620
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchaudio/prefetch.sh b/pkgs/development/python-modules/torchaudio/prefetch.sh
> @@ -0,0 +1,36 @@
> [...]
> +version=$1
> +
> +bucket="https://download.pytorch.org/whl"
> +
> +url_and_key_list=(
> +"x86_64-linux-37 $bucket/torchaudio-${version}-cp37-cp37m-linux_x86_64.whl torchaudio-${version}-cp37-cp37m-linux_x86_64.whl"
> +"x86_64-linux-38 $bucket/torchaudio-${version}-cp38-cp38-linux_x86_64.whl torchaudio-${version}-cp38-cp38-linux_x86_64.whl"
> +"x86_64-linux-39 $bucket/torchaudio-${version}-cp39-cp39-linux_x86_64.whl torchaudio-${version}-cp39-cp39-linux_x86_64.whl"

```suggestion
  "x86_64-linux-37 $bucket/torchaudio-${version}-cp37-cp37m-linux_x86_64.whl torchaudio-${version}-cp37-cp37m-linux_x86_64.whl"
  "x86_64-linux-38 $bucket/torchaudio-${version}-cp38-cp38-linux_x86_64.whl torchaudio-${version}-cp38-cp38-linux_x86_64.whl"
  "x86_64-linux-39 $bucket/torchaudio-${version}-cp39-cp39-linux_x86_64.whl torchaudio-${version}-cp39-cp39-linux_x86_64.whl"
```
