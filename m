From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netcdf fails to build for aarch64
Date: Tue, 17 Aug 2021 18:09:20 +0000
Message-ID: <115788.c900521289@nixpkgs.nixlore.dev>
In-Reply-To: <115788@nixpkgs.nixlore.dev>
References: <115788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115788#issuecomment-900521289
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 4. Upgrade netcdf (https://github.com/Unidata/netcdf-c/issues/1938#issuecomment-768511994). (Not sure if this will work.)

Doesn't work currently, creates a different test failure: https://github.com/Unidata/netcdf-c/issues/1857#issuecomment-900520480 -> https://github.com/Unidata/netcdf-c/issues/1971#issuecomment-900520670
