From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvpx fails to cross-compile to armv7l-hf-multiplatform
Date: Sat, 14 Jan 2023 00:30:14 +0000
Message-ID: <208746.c1382606329@nixpkgs.nixlore.dev>
In-Reply-To: <208746@nixpkgs.nixlore.dev>
References: <208746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208746#issuecomment-1382606329
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  disabling multi_res_encoding
  enabling vp9_temporal_denoising
  disabling coefficient_range_checking
  disabling vp9_highbitdepth
  disabling experimental
Unrecognized toolchain 'armv6-linux-gcc'

Configuration failed. This could reflect a misconfiguration of your
toolchains, improper options selected, or another problem. If you
don't see any useful error messages above, the next step is to look
at the configure error log file (config.log) to determine what
configure was trying to do when it died
```
After applying your patch, I wasn't able to build it. I'm going to look into what `libvpx` wants it to be so it could compile.
