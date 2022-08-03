From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_nvidia=5Fx11:_390.151_=E2=86=92_390.154,_470.12?= =?utf-8?q?9.06_=E2=86=92_470.141.03,_515.57_=E2=86=92_515.65.01?=
Date: Wed, 03 Aug 2022 09:33:56 +0000
Message-ID: <184980.c1203713942@nixpkgs.nixlore.dev>
In-Reply-To: <184980@nixpkgs.nixlore.dev>
References: <184980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184980#issuecomment-1203713942
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As kernel has been updated to 5.19, the patch for 5.19 has to be added too:

https://gitlab.com/herecura/packages/nvidia-390xx-dkms/-/raw/herecura/kernel-5.19.patch

> ++ (patch390 {
>           version = "5.19";
>           sha256 = ""; # Replace with suggested hash.
> })

Did you test that?
