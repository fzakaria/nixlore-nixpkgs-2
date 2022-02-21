From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.jaxlibWithCuda` build failure on x86_64-linux as of `55283f4f`
Date: Mon, 21 Feb 2022 12:58:25 +0000
Message-ID: <161218.c1046850808@nixpkgs.nixlore.dev>
In-Reply-To: <161218@nixpkgs.nixlore.dev>
References: <161218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161218#issuecomment-1046850808
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another network issue:
```
error: unable to download '[ploop.cachix.org/nar/483eec346f5248f5c300c9bc91e5a9cae2a5248adc20411217f14988a1f2ce01.nar.xz](https://ploop.cachix.org/nar/483eec346f5248f5c300c9bc91e5a9cae2a5248adc20411217f14988a1f2ce01.nar.xz)': HTTP error 200 ('') (curl error: Stream error in the HTTP/2 framing layer)
error: some substitutes for the outputs of derivation '/nix/store/70svk1ypawsq219vxjq6qirp2mxwzdcx-python3.9-jaxlib-0.3.0.drv' failed (usually happens due to networking issues); try '--fallback' to build derivation from source
```
