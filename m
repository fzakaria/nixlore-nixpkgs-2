From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: 0.8.4 -> 0.8.5
Date: Thu, 08 Oct 2020 08:16:17 +0000
Message-ID: <99965.c705409583@nixpkgs.nixlore.dev>
In-Reply-To: <99965@nixpkgs.nixlore.dev>
References: <99965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99965#issuecomment-705409583
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please address build failure:
```
builder for '/nix/store/r8gv15g1vq50vs5wrwf9npk50gzdmglm-zfs-user-0.8.5.drv' failed with exit code 1; last 10 log lines:
  substituteStream(): WARNING: pattern 'zfs-import-cache.service' doesn't match anything in file '/nix/store/s7f85wblnjx04amif5k0p7083hfb61mx-zfs-user-0.8.5/etc/systemd/system/zfs-zed.service'
  substituteStream(): WARNING: pattern 'zfs-import-cache.service' doesn't match anything in file '/nix/store/s7f85wblnjx04amif5k0p7083hfb61mx-zfs-user-0.8.5/etc/systemd/system/zfs.target'
  install: creating directory '/nix/store/s7f85wblnjx04amif5k0p7083hfb61mx-zfs-user-0.8.5/share/bash-completion'
  install: creating directory '/nix/store/s7f85wblnjx04amif5k0p7083hfb61mx-zfs-user-0.8.5/share/bash-completion/completions'
  'contrib/bash_completion.d/zfs' -> '/nix/store/s7f85wblnjx04amif5k0p7083hfb61mx-zfs-user-0.8.5/share/bash-completion/completions/zfs'
  post-installation fixup
  Moving /nix/store/s7f85wblnjx04amif5k0p7083hfb61mx-zfs-user-0.8.5/lib/pkgconfig to /nix/store/xn0z69cxh4ardyl7zq89gvdsxf6826zh-zfs-user-0.8.5-dev/lib/pkgconfig
  rmdir: failed to remove '/nix/store/s7f85wblnjx04amif5k0p7083hfb61mx-zfs-user-0.8.5/lib': Directory not empty
  Moving /nix/store/gryks8p55h34b6jqighzqh2hjfknhhrd-zfs-user-0.8.5-lib/lib/pkgconfig to /nix/store/xn0z69cxh4ardyl7zq89gvdsxf6826zh-zfs-user-0.8.5-dev/lib/pkgconfig
  mv: cannot overwrite non-directory '/nix/store/xn0z69cxh4ardyl7zq89gvdsxf6826zh-zfs-user-0.8.5-dev/lib/pkgconfig' with directory '/nix/store/gryks8p55h34b6jqighzqh2hjfknhhrd-zfs-user-0.8.5-lib/lib/pkgconfig'
```
