From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gdal: 3.4.2 -> 3.5.2
Date: Wed, 29 Jun 2022 22:31:25 +0000
Message-ID: <179406.c1170559349@nixpkgs.nixlore.dev>
In-Reply-To: <179406@nixpkgs.nixlore.dev>
References: <179406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179406#issuecomment-1170559349
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rasterio failure is probably due to https://github.com/OSGeo/gdal/issues/6004.
The fiona failure is tracked upstream: https://github.com/Toblerity/Fiona/issues/1099.
