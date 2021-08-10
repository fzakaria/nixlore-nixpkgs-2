From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdal: 3.2.2 -> 3.3.1
Date: Tue, 10 Aug 2021 13:04:35 +0000
Message-ID: <132852.c896009976@nixpkgs.nixlore.dev>
In-Reply-To: <132852@nixpkgs.nixlore.dev>
References: <132852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132852#issuecomment-896009976
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream's approach to fixing Fiona is to run tests with GDAL_ENABLE_DEPRECATED_DRIVER_GTM=YES
https://github.com/Toblerity/Fiona/commit/0d8f01dda3c24a70ac7dc56af2e3ffd6b7393cda
