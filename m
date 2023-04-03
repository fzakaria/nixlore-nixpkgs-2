From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: consider splitting libnvcuvid out from nvidia_driver
Date: Mon, 03 Apr 2023 09:49:51 +0000
Message-ID: <224294.c1494016185@nixpkgs.nixlore.dev>
In-Reply-To: <224294@nixpkgs.nixlore.dev>
References: <224294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224294#issuecomment-1494016185
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ❯ readelf -p .rodata /run/opengl-driver/lib/libnvcuvid.so | grep version
>  [5c97e0]  Library version doesn't match driver version [NV_ERR_LIB_RM_VERSION_MISMATCH]

Pretty much all the nvidia userspace libraries are version-locked to the associated driver version, so this won't work.
