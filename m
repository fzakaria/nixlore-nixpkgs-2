From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Can=E2=80=99t_install_VirtualBox_on_NixOS_20.09?=
Date: Mon, 14 Sep 2020 21:24:22 +0000
Message-ID: <97999.c692322547@nixpkgs.nixlore.dev>
In-Reply-To: <97999@nixpkgs.nixlore.dev>
References: <97999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97999#issuecomment-692322547
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed it by using older version of `boot.kernelPackages`. I was using `pkgs.linuxPackages_latest`. I also tried to use `pkgs.linuxPackages_5_8` both values are making VirtualBox fail to build. I tried older version `pkgs.linuxPackages_5_7` and it did work for me.

The commit that fixes it: https://github.com/unclechu/nixos-config/commit/41e8bc34a12d018f645cfabcd892cab381e583c1
