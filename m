From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compiling nixos for armv6l failing to build File-ShareDir
Date: Mon, 08 Feb 2021 12:23:40 +0000
Message-ID: <112173.c775109061@nixpkgs.nixlore.dev>
In-Reply-To: <112173@nixpkgs.nixlore.dev>
References: <112173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112173#issuecomment-775109061
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also affects aarch64 cross compilation:

```
builder for '/nix/store/g3bacm74bdrk1pga8smxja10rh1g508b-perl5.32.0-File-ShareDir-1.118-aarch64-unknown-linux-gnu.drv' failed with exit code 255
# running Build.PL --prefix /nix/store/fnn2l9mp4b4jl1ainvk9ah50dlwmdqin-perl5.32.0-Module-Build-0.4231-aarch64-unknown-linux-gnu --installdirs site --config perl=/nix/store/6i92b6cwh4hqhykjc723wpvav8xqkhin-perl-5.32.0-aarch64-unknown-linux-gnu-mini/bin/perl --fullperl "/nix/store/n76dvh71a0kmbh1nxgf0x3n82cmiqvvk-perl-5.32.0/bin/perl"
Checking prerequisites...
  test_requires:
    !  Couldn't find a $VERSION in prerequisite File::Temp

Checking optional features...
inc_bundling_support....disabled
  requires:
    ! inc::latest is not installed

ERRORS/WARNINGS FOUND IN PREREQUISITES.  You may wish to install the versions
of the modules indicated above before proceeding with this installation

Attempt to reload Scalar/Util.pm aborted.
Compilation failed in require at /nix/store/2bm3hqd4cvrjks5vlmps7d4mz2awgw8j-perl-5.32.0-aarch64-unknown-linux-gnu/lib/perl5/5.32.0/aarch64-linux/Data/Dumper.pm line 304.
Couldn't run Build.PL: No such file or directory at lib/Module/Build/Compat.pm line 341.
builder for '/nix/store/4ga0br1ylnflgn08f64xc2kyvlz6hd7k-perl5.32.0-Module-Build-0.4231-aarch64-unknown-linux-gnu.drv' failed with exit code 2
```
