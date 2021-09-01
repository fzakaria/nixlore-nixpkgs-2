From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdal: 3.2.2 -> 3.3.1
Date: Wed, 01 Sep 2021 23:15:12 +0000
Message-ID: <132852.c910881050@nixpkgs.nixlore.dev>
In-Reply-To: <132852@nixpkgs.nixlore.dev>
References: <132852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132852#issuecomment-910881050
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upstream's approach to fixing Fiona is to run tests with GDAL_ENABLE_DEPRECATED_DRIVER_GTM=YES
> [Toblerity/Fiona@0d8f01d](https://github.com/Toblerity/Fiona/commit/0d8f01dda3c24a70ac7dc56af2e3ffd6b7393cda)

There is still 1 failed test with `GDAL_ENABLE_DEPRECATED_DRIVER_GTM=YES`.
