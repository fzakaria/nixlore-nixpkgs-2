From: "wexder" <wexder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netclient: init at 0.21.0
Date: Sun, 10 Sep 2023 10:04:45 +0000
Message-ID: <244197.c1712772025@nixpkgs.nixlore.dev>
In-Reply-To: <244197@nixpkgs.nixlore.dev>
References: <244197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244197#issuecomment-1712772025
X-GitHub-Login: wexder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From ofborg x86_64-darwin
> 
> ```
> trying https://github.com/gravitl/netclient/archive/v0.20.6.tar.gz
>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
>                                  Dload  Upload   Total   Spent    Left  Speed
>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
> 100  311k    0  311k    0     0   2401      0 --:--:--  0:02:13 --:--:--     0
> curl: (92) HTTP/2 stream 1 was not closed cleanly: CANCEL (err 8)
> error: cannot download source from any mirror
> error: builder for '/nix/store/gsqsmbipncg3qm4s62ppiv4fnrlgv3s6-source.drv' failed with exit code 1;
>        last 8 log lines:
>        >
>        > trying https://github.com/gravitl/netclient/archive/v0.20.6.tar.gz
>        >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
>        >                                  Dload  Upload   Total   Spent    Left  Speed
>        >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
>        > 100  311k    0  311k    0     0   2401      0 --:--:--  0:02:13 --:--:--     0
>        > curl: (92) HTTP/2 stream 1 was not closed cleanly: CANCEL (err 8)
>        > error: cannot download source from any mirror
>        For full logs, run 'nix log /nix/store/gsqsmbipncg3qm4s62ppiv4fnrlgv3s6-source.drv'.
> error: 1 dependencies of derivation '/nix/store/fxj7161d9x4yz6iw1s0bkn612j2gb9vv-netclient-0.20.6-go-modules.drv' failed to build
> ```
> 
> From ofborg aarch64-darwin
> 
> ```
> unpacking source archive /private/tmp/nix-build-source.drv-0/v0.20.6.tar.gz
> gzip: stdin: unexpected end of file
> tar: Unexpected EOF in archive
> tar: Unexpected EOF in archive
> tar: Error is not recoverable: exiting now
> do not know how to unpack source archive /private/tmp/nix-build-source.drv-0/v0.20.6.tar.gz
> error: builder for '/nix/store/is1qv86jnr5nr21nvxv3sz8mgm9mpd72-source.drv' failed with exit code 1;
>        last 10 log lines:
>        >                                  Dload  Upload   Total   Spent    Left  Speed
>        >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
>        > 100 3392k    0 3392k    0     0   9442      0 --:--:--  0:06:07 --:--:--     0
>        > unpacking source archive /private/tmp/nix-build-source.drv-0/v0.20.6.tar.gz
>        >
>        > gzip: stdin: unexpected end of file
>        > tar: Unexpected EOF in archive
>        > tar: Unexpected EOF in archive
>        > tar: Error is not recoverable: exiting now
>        > do not know how to unpack source archive /private/tmp/nix-build-source.drv-0/v0.20.6.tar.gz
>        For full logs, run 'nix log /nix/store/is1qv86jnr5nr21nvxv3sz8mgm9mpd72-source.drv'.
> error: 1 dependencies of derivation '/nix/store/jz7krwaxjmzd79ifiyi966rns7b85in3-netclient-0.20.6-go-modules.drv' failed to build
> ```

@Lord-Valen  Can you help me here ? If I understand it correctly, the source tar failed to download but only for darwin arch ? Why that could be ?
