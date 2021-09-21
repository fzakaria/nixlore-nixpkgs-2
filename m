From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.perl: fix build
Date: Tue, 21 Sep 2021 05:53:15 +0000
Message-ID: <138553.c923650835@nixpkgs.nixlore.dev>
In-Reply-To: <138553@nixpkgs.nixlore.dev>
References: <138553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138553#issuecomment-923650835
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkgsCross.aarch64-multiplatform.perl failed:
```
Running Mkbootstrap for B ()
Can't locate DynaLoader.pm in @INC (you may need to install the DynaLoader module) (@INC contains: /build/perl-5.34.0/cnf/stub /build/perl-5.34.0/cnf/cpan /build/perl-5.34.0/cpan/AutoLoader/lib /build/perl-5.34.0/dist/Exporter/lib /build/perl-5.34.0/dist/Cwd /build/perl-5.34.0/dist/Cwd/lib /build/perl-5.34.0/cpan/ExtUtils-Command/lib /build/perl-5.34.0/cpan/ExtUtils-Install/lib /build/perl-5.34.0/cpan/ExtUtils-MakeMaker/lib /build/perl-5.34.0/dist/ExtUtils-MakeMaker/lib /build/perl-5.34.0/cpan/ExtUtils-Manifest/lib /build/perl-5.34.0/cpan/File-Path/lib /build/perl-5.34.0/cpan/Pod-Simple/lib /build/perl-5.34.0/cpan/Pod-Escapes/lib /build/perl-5.34.0/ext/File-Find/lib /build/perl-5.34.0/ext/re /build/perl-5.34.0/cpan/ExtUtils-Constant/lib /build/perl-5.34.0/dist/ExtUtils-ParseXS/lib /build/perl-5.34.0/dist/constant/lib /build/perl-5.34.0/cpan/Getopt-Long/lib /build/perl-5.34.0/cpan/Text-Tabs/lib /build/perl-5.34.0/dist/Carp/lib /build/perl-5.34.0/cpan/podlators/lib /build/perl-5.34.0/cpan/parent/lib /build/perl-5.34.0/cpan/version/lib /build/perl-5.34.0/dist/Pod-Simple/lib /build/perl-5.34.0/dist/if /build/perl-5.34.0/lib ../../lib .) at /build/perl-5.34.0/cpan/ExtUtils-MakeMaker/lib/ExtUtils/Mkbootstrap.pm line 28.
make[2]: *** [Makefile:451: B.bs] Error 2
make[2]: Leaving directory '/build/perl-5.34.0/ext/B'
make[1]: *** [Makefile:235: ext/B/pm_to_blib] Error 2
make[1]: Leaving directory '/build/perl-5.34.0'
make: *** [Makefile:81: all] Error 2
builder for '/nix/store/vl4fy433w7fmnk1vdsfw2r3933dxpxda-perl-5.34.0-aarch64-unknown-linux-gnu.drv' failed with exit code 2
error: build of '/nix/store/vl4fy433w7fmnk1vdsfw2r3933dxpxda-perl-5.34.0-aarch64-unknown-linux-gnu.drv' failed
```
