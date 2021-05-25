From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] GIS: random bumps
Date: Tue, 25 May 2021 22:35:36 +0000
Message-ID: <124299.c848313643@nixpkgs.nixlore.dev>
In-Reply-To: <124299@nixpkgs.nixlore.dev>
References: <124299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124299#issuecomment-848313643
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

QMapShack fails with
```
-- Found Threads: TRUE
-- Found GDAL: /nix/store/fjry6cwbjh69d7wqyybkzldznx31vzjs-gdal-3.2.2/lib/libgdal.so (found version "3.2.2")
-- Found JPEG: /nix/store/0byg8crnnyg1wki90c9r9ffcv423q5f4-libjpeg-turbo-2.0.6/lib/libjpeg.so (found version "62")
-- Found ROUTINO: /nix/store/yfm1npjxfwkf60fv4dwhhhikfwsljzy8-routino-3.3.3/lib/libroutino.so
-- Found ROUTINO: /nix/store/yfm1npjxfwkf60fv4dwhhhikfwsljzy8-routino-3.3.3/include
-- Found ROUTINO: /nix/store/yfm1npjxfwkf60fv4dwhhhikfwsljzy8-routino-3.3.3/share/routino
-- Found ZLIB: /nix/store/65ys3k6gn2s27apky0a0la7wryg3az9q-zlib-1.2.11/lib/libz.so (found version "1.2.11")
-- Could not find ALGLIB using internal code.
CMake Error at CMakeLists.txt:166 (message):
  You need at least PROJ 7.2.1 or newer.
```
which cofuses me a lot.
