From: "t184256" <t184256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi: 19.1 -> 19.2
Date: Mon, 11 Oct 2021 07:23:58 +0000
Message-ID: <141049.c939759976@nixpkgs.nixlore.dev>
In-Reply-To: <141049@nixpkgs.nixlore.dev>
References: <141049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141049#issuecomment-939759976
X-GitHub-Login: t184256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting

```
trying https://github.com/xbmc/xbmc/archive/19.2-Matrix.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   122  100   122    0     0    288      0 --:--:-- --:--:-- --:--:--   287
100 49.9M    0 49.9M    0     0  9061k      0 --:--:--  0:00:05 --:--:-- 11.3M
unpacking source archive /build/19.2-Matrix.tar.gz
```

```
error: hash mismatch in fixed-output derivation '/nix/store/h3lw5c2y012dspwcdd6lk93qy0083imk-source.drv':
         specified: sha256-MkHbAad529mdEcXQjmVL9MPn7zRIgltwLGOa7YzLg2E=
            got:    sha256-w5m7xlnjQDJ4l75b3ctF0wMZ4kqi+H0X6WFLs0gV6lM=
```

```
$  nix-prefetch-url --unpack https://github.com/xbmc/xbmc/archive/19.2-Matrix.tar.gz
path is '/nix/store/7828wmn05p8fdfmgpb0l7dkyhkv5hfqd-19.2-Matrix.tar.gz'
0lza2m4b6jv1x4bpvy529bi1j0yk8p5xsnxyjxw34h73b73bp6f3
```

Is it just me or has the archive changed?
