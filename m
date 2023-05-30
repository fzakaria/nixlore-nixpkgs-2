From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdal: 2.4.3 -> 2.5.4
Date: Tue, 30 May 2023 14:27:26 +0000
Message-ID: <215960.c1568534590@nixpkgs.nixlore.dev>
In-Reply-To: <215960@nixpkgs.nixlore.dev>
References: <215960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215960#issuecomment-1568534590
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GRASS fails on following error:

```
checking whether to use GDAL... yes
checking for gdal-config... /nix/store/76bsjqgp27k2ymma426snwqa82ip56q5-gdal-3.6.4/bin/gdal-config
checking whether to use libLAS... no
checking whether to use PDAL... yes
checking for pdal-config... /nix/store/fzkglyvnwwyw239jmzwk3sgi2avzpl7a-pdal-2.5.4/bin/pdal-config
checking whether we are using the GNU C++ compiler... yes
checking whether g++ accepts -g... yes
configure: error: *** Unable to locate suitable (>=1.7.1) PDAL library.
error: builder for '/nix/store/j7r3773a6x8ppls28g9mia9n1d1jv86c-grass-8.2.1.drv' failed with exit code 1;
       last 10 log lines:
       > checking for readline in -lreadline... yes
       > checking for add_history in -lhistory... yes
       > checking whether to use GDAL... yes
       > checking for gdal-config... /nix/store/76bsjqgp27k2ymma426snwqa82ip56q5-gdal-3.6.4/bin/gdal-config
       > checking whether to use libLAS... no
       > checking whether to use PDAL... yes
       > checking for pdal-config... /nix/store/fzkglyvnwwyw239jmzwk3sgi2avzpl7a-pdal-2.5.4/bin/pdal-config
       > checking whether we are using the GNU C++ compiler... yes
       > checking whether g++ accepts -g... yes
       > configure: error: *** Unable to locate suitable (>=1.7.1) PDAL library.
       For full logs, run 'nix log /nix/store/j7r3773a6x8ppls28g9mia9n1d1jv86c-grass-8.2.1.drv'.
```
