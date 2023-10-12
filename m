From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: 2.7.4 -> 2.7.5
Date: Thu, 12 Oct 2023 18:43:36 +0000
Message-ID: <260548.c1760188362@nixpkgs.nixlore.dev>
In-Reply-To: <260548@nixpkgs.nixlore.dev>
References: <260548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260548#issuecomment-1760188362
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you seem to either have committed a wrong hash, or they might have rolled the tag:
```
source> building '/nix/store/g8mgv1minya7q1ihx2ppqscyqfg757yv-source.drv'
source> 
source> trying https://github.com/caddyserver/dist/archive/v2.7.5.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
source> 100 24578    0 24578    0     0  28591      0 --:--:-- --:--:-- --:--:-- 60536
source> unpacking source archive /build/v2.7.5.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/g8mgv1minya7q1ihx2ppqscyqfg757yv-source.drv':
         specified: sha256-b4cDDUcdVoB7kU677nrKf8W/5QMnB5vEaPYVBMllEA8=
            got:    sha256-aZ7hdAZJH1PvrX9GQLzLquzzZG3LZSKOvt7sWQhTiR8=
```
