From: "notgne2" <notgne2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vmware-horizon-client crashes upon attempting to connect
Date: Fri, 15 Jan 2021 22:19:14 +0000
Message-ID: <109312.c761227817@nixpkgs.nixlore.dev>
In-Reply-To: <109312@nixpkgs.nixlore.dev>
References: <109312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109312#issuecomment-761227817
X-GitHub-Login: notgne2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found another somewhat awkward issue though, it can't launch `chromium` for authentication. Both of the `LD_LIBRARY_PATH` overrides make it fail with an error like this:
```
/nix/store/sz86qyrx35xf1bidsfyvi5c5qvd822sc-chromium-unwrapped-87.0.4280.88/libexec/chromium/chromium: error while loading shared libraries: libpng12.so.0: cannot open shared object file: No such file or directory
```
or this:
```
/nix/store/sz86qyrx35xf1bidsfyvi5c5qvd822sc-chromium-unwrapped-87.0.4280.88/libexec/chromium/chromium: symbol lookup error: /nix/store/sz86qyrx35xf1bidsfyvi5c5qvd822sc-chromium-unwrapped-87.0.4280.88/libexec/chromium/chromium: undefined symbol: jpeg_crop_scanline, version LIBJPEG_6.2
```
