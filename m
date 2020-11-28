From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.LaTeXML: patch shebangs to use full path to perl on darwin
Date: Sat, 28 Nov 2020 19:53:14 +0000
Message-ID: <105271.c735282996@nixpkgs.nixlore.dev>
In-Reply-To: <105271@nixpkgs.nixlore.dev>
References: <105271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105271#issuecomment-735282996
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
ormat error: file is too short
 at /nix/store/swsbd5a4pvzm6sg8dvkxck8qi8vzaasy-perl5.30.3-Archive-Zip-1.68/lib/perl5/site_perl/5.30.3/Archive/Zip/Archive.pm line 1031.
    Archive::Zip::Archive::_findEndOfCentralDirectory(Archive::Zip::Archive=HASH(0x1098168), IO::File=GLOB(0x452c48)) called at /nix/store/swsbd5a4pvzm6sg8dvkxck8qi8vzaasy-perl5.30.3-Archive-Zip-1.68/lib/perl5/site_perl/5.30.3/Archive/Zip/Archive.pm line 761
    Archive::Zip::Archive::readFromFileHandle(Archive::Zip::Archive=HASH(0x1098168), IO::File=GLOB(0x452c48), "931_testor95.epub") called at /nix/store/swsbd5a4pvzm6sg8dvkxck8qi8vzaasy-perl5.30.3-Archive-Zip-1.68/lib/perl5/site_perl/5.30.3/Archive/Zip/Archive.pm line 729
    Archive::Zip::Archive::read(Archive::Zip::Archive=HASH(0x1098168), "931_testor95.epub") called at t/931_epub.t line 35

#   Failed test 'epub file successfully loads as Archive::Zip object'
#   at t/931_epub.t line 35.
#          got: '3'
#     expected: '0'

#   Failed test 'correct number of files were present in final ePub'
#   at t/931_epub.t line 36.
#          got: '0'
#     expected: '10'

#   Failed test 'correct files were present in final ePub: '
#   at t/931_epub.t line 38.

#   Failed test 'log file was written to epub'
#   at t/931_epub.t line 41.
Can't call method "contents" on an undefined value at t/931_epub.t line 42.
# Tests were run but no plan was declared and done_testing() was not seen.
# Looks like your test exited with 25 just after 7.
```
