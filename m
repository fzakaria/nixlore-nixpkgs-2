From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos-21.11:_perlPackages.ImageMagick_fails_to_build_(Shutt?= =?utf-8?q?er=E2=80=99s_dependency)?=
Date: Wed, 26 Jan 2022 11:20:20 +0000
Message-ID: <156826.c1022105358@nixpkgs.nixlore.dev>
In-Reply-To: <156826@nixpkgs.nixlore.dev>
References: <156826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156826#issuecomment-1022105358
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems fontconfig is not the only problem here:
> t/read.t .......... 1/47 Readimage (input_gray_lsb_double.mat): Exception 425: unexpected end-of-file `input_gray_lsb_double.mat' @ error/mat.c/ReadMATImage/1302 at t/subroutines.pl line 317.
