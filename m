From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apacheHttpdPackages: drop mod_evasive, use recurseIntoAttrs for apacheHttpdPackages
Date: Mon, 22 Mar 2021 19:46:08 +0000
Message-ID: <117269.c804346149@nixpkgs.nixlore.dev>
In-Reply-To: <117269@nixpkgs.nixlore.dev>
References: <117269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117269#issuecomment-804346149
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117269` at a63ce767 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)

  19 packages built successfully:

- apacheHttpdPackages.apacheHttpd (apacheHttpdPackages_2_4.apacheHttpd)
- apacheHttpdPackages.mod_auth_mellon (apacheHttpdPackages_2_4.mod_auth_mellon)
- apacheHttpdPackages.mod_ca (apacheHttpdPackages_2_4.mod_ca)
- apacheHttpdPackages.mod_crl (apacheHttpdPackages_2_4.mod_crl)
- apacheHttpdPackages.mod_csr (apacheHttpdPackages_2_4.mod_csr)
- apacheHttpdPackages.mod_dnssd (apacheHttpdPackages_2_4.mod_dnssd)
- apacheHttpdPackages.mod_fastcgi (apacheHttpdPackages_2_4.mod_fastcgi)
- apacheHttpdPackages.mod_ocsp (apacheHttpdPackages_2_4.mod_ocsp)
- apacheHttpdPackages.mod_pkcs12 (apacheHttpdPackages_2_4.mod_pkcs12)
- apacheHttpdPackages.mod_python (apacheHttpdPackages_2_4.mod_python)
- apacheHttpdPackages.mod_scep (apacheHttpdPackages_2_4.mod_scep)
- apacheHttpdPackages.mod_spkac (apacheHttpdPackages_2_4.mod_spkac)
- apacheHttpdPackages.mod_timestamp (apacheHttpdPackages_2_4.mod_timestamp)
- apacheHttpdPackages.mod_wsgi (apacheHttpdPackages.mod_wsgi2 ,apacheHttpdPackages_2_4.mod_wsgi ,apacheHttpdPackages_2_4.mod_wsgi2)
- apacheHttpdPackages.mod_wsgi3 (apacheHttpdPackages_2_4.mod_wsgi3)
- apacheHttpdPackages.php (apacheHttpdPackages_2_4.php)
- apacheHttpdPackages.subversion (apacheHttpdPackages_2_4.subversion)
- perl530Packages.libapreq2
- perl532Packages.libapreq2

--------

Result of `nixpkgs-review pr 117269` at a63ce767 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  21 packages built successfully:

- apacheHttpdPackages.apacheHttpd (apacheHttpdPackages_2_4.apacheHttpd)
- apacheHttpdPackages.mod_auth_mellon (apacheHttpdPackages_2_4.mod_auth_mellon)
- apacheHttpdPackages.mod_ca (apacheHttpdPackages_2_4.mod_ca)
- apacheHttpdPackages.mod_crl (apacheHttpdPackages_2_4.mod_crl)
- apacheHttpdPackages.mod_csr (apacheHttpdPackages_2_4.mod_csr)
- apacheHttpdPackages.mod_dnssd (apacheHttpdPackages_2_4.mod_dnssd)
- apacheHttpdPackages.mod_fastcgi (apacheHttpdPackages_2_4.mod_fastcgi)
- apacheHttpdPackages.mod_ocsp (apacheHttpdPackages_2_4.mod_ocsp)
- apacheHttpdPackages.mod_perl (apacheHttpdPackages_2_4.mod_perl)
- apacheHttpdPackages.mod_pkcs12 (apacheHttpdPackages_2_4.mod_pkcs12)
- apacheHttpdPackages.mod_python (apacheHttpdPackages_2_4.mod_python)
- apacheHttpdPackages.mod_scep (apacheHttpdPackages_2_4.mod_scep)
- apacheHttpdPackages.mod_spkac (apacheHttpdPackages_2_4.mod_spkac)
- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- apacheHttpdPackages.mod_timestamp (apacheHttpdPackages_2_4.mod_timestamp)
- apacheHttpdPackages.mod_wsgi (apacheHttpdPackages.mod_wsgi2 ,apacheHttpdPackages_2_4.mod_wsgi ,apacheHttpdPackages_2_4.mod_wsgi2)
- apacheHttpdPackages.mod_wsgi3 (apacheHttpdPackages_2_4.mod_wsgi3)
- apacheHttpdPackages.php (apacheHttpdPackages_2_4.php)
- apacheHttpdPackages.subversion (apacheHttpdPackages_2_4.subversion)
- perl530Packages.libapreq2
- perl532Packages.libapreq2

  4 suggestions:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/http/apache-modules/mod_perl/default.nix:12:3:
```
   |
12 |   buildInputs = [ apacheHttpd perl ];
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/http/apache-modules/mod_perl/default.nix:12:3:
```
   |
12 |   buildInputs = [ apacheHttpd perl ];
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/servers/http/apache-modules/mod_perl/default.nix:13:3:
```
   |
13 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/http/apache-modules/mod_perl/default.nix:18:3:
```
   |
18 |   installPhase = ''
   |   ^
```
