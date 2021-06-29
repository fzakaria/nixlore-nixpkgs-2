From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exiv2: 0.27.3 -> 0.27.4
Date: Tue, 29 Jun 2021 21:19:51 +0000
Message-ID: <127172.c870926427@nixpkgs.nixlore.dev>
In-Reply-To: <127172@nixpkgs.nixlore.dev>
References: <127172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127172#issuecomment-870926427
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Broken on darwin.
>
> Needs more information.
```
[ERROR] The output of the testcase mismatch the reference
[INFO] The output has been saved to file /private/var/folders/wf/qxrs82v946n91pb5s71n3dy80000gp/T/nix-build-exiv2-0.27.4.drv-0/source/test/tmp/conversions.out
[INFO] simply_diff:
/private/var/folders/wf/qxrs82v946n91pb5s71n3dy80000gp/T/nix-build-exiv2-0.27.4.drv-0/source/test/data/conversions.out: 204 lines
/private/var/folders/wf/qxrs82v946n91pb5s71n3dy80000gp/T/nix-build-exiv2-0.27.4.drv-0/source/test/tmp/conversions.out: 214 lines
The first mismatch is in line 46:
< Xmp.exif.UserComment                         LangAlt     1  lang="x-default" This is a JIS encoded Exif user comment. Or was it?
> Warning: Charset conversion required but no character mapping functionality available.

----------------------------------------------------------------------
Ran 24 tests in 37.348s

FAILED (errors=1)
make[3]: *** [CMakeFiles/tests.dir/build.make:76: CMakeFiles/tests] Error 1
```
