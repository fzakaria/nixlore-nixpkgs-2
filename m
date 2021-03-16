From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 99: gdal-2.4.4: 2 advisories [9.8]
Date: Tue, 16 Mar 2021 15:29:28 +0000
Message-ID: <113438.c800363840@nixpkgs.nixlore.dev>
In-Reply-To: <113438@nixpkgs.nixlore.dev>
References: <113438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113438#issuecomment-800363840
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, both patches were backported into `gdal` `2.4.4`!
  - [CVE-2019-17545](https://nvd.nist.gov/vuln/detail/CVE-2019-17545): see https://github.com/OSGeo/gdal/blob/release/2.4/gdal/ogr/ogr_expat.cpp .
  - [CVE-2019-17546](https://nvd.nist.gov/vuln/detail/CVE-2019-17546): see https://github.com/OSGeo/gdal/blob/release/2.4/gdal/frmts/gtiff/libtiff/tif_getimage.c .
