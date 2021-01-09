From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_zen: 5.10.1 -> 5.10.5
Date: Sat, 09 Jan 2021 22:48:39 +0000
Message-ID: <108688.c757379136@nixpkgs.nixlore.dev>
In-Reply-To: <108688@nixpkgs.nixlore.dev>
References: <108688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108688#issuecomment-757379136
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timokau All 5 of those fail to build on 5.10.1 for me:

```
error: --- Error ------------------------------------------------------------------------- nix-build
build of '/nix/store/3n94pgmjbadzmnnjks8sd2qfa1wi1qq0-amdgpu-pro-17.40-5.10.1.drv', '/nix/store/airnwkxq4s6mwvachd2s3whvl1c55lgl-nvidia-x11-340.108-5.10.1.drv', '/nix/store/j08fnl48v5kvh5mrzxnpf9n7rcj2zgf5-mwprocapture-1.2.4177-5.10.1.drv', '/nix/store/m356qs6icafii1xh0nkmcy3afi0khza9-nvidia-x11-390.138-5.10.1.drv', '/nix/store/wj2gxkdk60sm8m38ynlcan2zx87qkhzj-ati-drivers-15.12-5.10.1.drv' failed
```
