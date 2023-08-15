From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gdal: introduce a gdalMinimal variant with a smaller closure size
Date: Tue, 15 Aug 2023 18:36:38 +0000
Message-ID: <249220.c1679414712@nixpkgs.nixlore.dev>
In-Reply-To: <249220@nixpkgs.nixlore.dev>
References: <249220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249220#issuecomment-1679414712
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pulling out netcdf and armadillo brought it down to 270MiB! I think we can call that good for a first cut in terms of size, at least.

```
austin@GANON:~/src/nixpkgs$ nix path-info -Srh ./result-2 | tail -1
/nix/store/b6s4g7ajpky5fb0m03h4xa469yi6n74l-gdal-3.7.1                   273.2M
```
