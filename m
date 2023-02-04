From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] frigate: init at 0.12.0
Date: Sat, 04 Feb 2023 02:00:52 +0000
Message-ID: <214428.c1416601767@nixpkgs.nixlore.dev>
In-Reply-To: <214428@nixpkgs.nixlore.dev>
References: <214428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214428#issuecomment-1416601767
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
openvino> -- /nix/store/v73ppkjk196bwsjm6yy9yv80bdq7q68v-pkg-config-wrapper-0.29.2/bin/pkg-config: tbb (2020.3) is found at /nix/store/2d2lhp3b4fwva16v4hnxswwc99z0k3ab-tbb-2020.3
openvino> -- TBB (2020.3) is found at 
openvino> -- Downloading from https://download.01.org/opencv/master/openvinotoolkit/thirdparty/linux/tbbbind_2_5_static_lin_v2.tgz to /build/source/temp/download/tbbbind_2_5_static_lin_v2.tgz ...
openvino> -- Downloading from https://download.01.org/opencv/master/openvinotoolkit/thirdparty/linux/tbbbind_2_5_static_lin_v2.tgz to /build/source/temp/download/tbbbind_2_5_static_lin_v2.tgz ...
openvino> CMake Error at cmake/developer_package/download/download.cmake:9 (file):
openvino>   file DOWNLOAD HASH mismatch
openvino> 
openvino>     for file: [/build/source/temp/download/tbbbind_2_5_static_lin_v2.tgz]
openvino>       expected hash: [865e7894c58402233caf0d1b288056e0e6ab2bf7c9d00c9dc60561c484bc90f4]
openvino>         actual hash: [e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855]
openvino>              status: [6;"Couldn't resolve host name"]
```

Found tbb via pkg-config, but still tries to download it. Maybe a version constraint. Possibly tomorrow.
