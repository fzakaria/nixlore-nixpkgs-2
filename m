From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: exodus
Date: Thu, 19 Oct 2023 09:53:21 +0000
Message-ID: <259735.c1770467229@nixpkgs.nixlore.dev>
In-Reply-To: <259735@nixpkgs.nixlore.dev>
References: <259735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259735#issuecomment-1770467229
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Reopen issue, problem is back
> 
> ```
> trying https://downloads.exodus.com/releases/exodus-linux-x64-23.5.8.zip
>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
>                                  Dload  Upload   Total   Spent    Left  Speed
>   0  6071    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
> curl: (22) The requested URL returned error: 403
> error: cannot download source from any mirror
> error: builder for '/nix/store/ls9cp8426c4agvpi1sx5khdyjb3w98xz-source.drv' failed with exit code 1
> error: 1 dependencies of derivation '/nix/store/3aywkp4dpgvqlbjjz4b4h2dxgyrfxp9f-exodus-23.5.8.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/86qkr70s142k7q8kzpmpdyvm55546af1-exodus-23.5.8_fish-completions.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/f2nmxqwdl2am6mkgvn2h145s0bvkb0r7-man-paths.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/b6rsdiyilf202wqh5k08qdf07sg59xps-system-path.drv' failed to build
> building '/nix/store/21ifwpzv4d050n4pf56jb6318jh5ifb2-time-1.9_fish-completions.drv'...
> building '/nix/store/aaimp8hy3xr0x0xj1ssqmj6a1n886bfi-totem-43.0_fish-completions.drv'...
> error: 1 dependencies of derivation '/nix/store/hgd3iaxa9f4sk6vklr48gssrzdfb1fps-nixos-system-SRT-SURFACE-NIXOS-23.05.4392.b5f8ec6be261.drv' failed to build
> ```

Try `wget -U "Mozilla/4.0 (compatible; MSIE 6.0; Windows NT 5.1; SV1)" https://downloads.exodus.com/releases/exodus-linux-x64-23.5.8.zip`
