From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obs-ndi does not build
Date: Sat, 04 Mar 2023 22:38:05 +0000
Message-ID: <219578.c1454909372@nixpkgs.nixlore.dev>
In-Reply-To: <219578@nixpkgs.nixlore.dev>
References: <219578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219578#issuecomment-1454909372
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hum, the full log is not very helpful
```
⌂14.11 [:~/Downloads] % nix log /nix/store/y7vda101cq3l5xgys39px2ak33s6n84c-Install_NDI_SDK_v5_Linux.tar.gz.drv

***
In order to use NDI SDK version 5.5.2, you need to comply with
NewTek's license and download the appropriate Linux tarball from:

  https://ndi.tv/sdk/

Once you have downloaded the file, please use the following command and
re-run the installation:

  $ nix-prefetch-url file://$PWD/Install_NDI_SDK_v5_Linux.tar.gz

***

⌂13.92 [:~/Downloads] %
```
However, the workaround that you gave works fine, thank you for that.
