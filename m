From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocrmypdf: 12.5.0 -> 12.6.0
Date: Wed, 06 Oct 2021 14:26:25 +0000
Message-ID: <140378.c936335507@nixpkgs.nixlore.dev>
In-Reply-To: <140378@nixpkgs.nixlore.dev>
References: <140378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140378#issuecomment-936335507
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my laptop:

```ShellSession
$ git checkout a573c35b3adc639bddf701ec80cd6d3d9284baff
...
$ nix-build -A ocrmypdf
...
trying https://github.com/jbarlow83/OCRmyPDF/archive/v12.6.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   127    0   127    0     0    549      0 --:--:-- --:--:-- --:--:--   547
100 7712k    0 7712k    0     0   245k      0 --:--:--  0:00:31 --:--:-- 1936k
unpacking source archive /build/v12.6.0.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/c3zgxpqnvkgnw7r81dfsjkrwv39wydbv-source.drv':
         specified: sha256-gFlQztrRN69HtR6sTJl8tryuTibxQrz97QcS5UkFOVs=
            got:    sha256-TxZNhN4W/da1aqpSfbQUsFh2UsorBvfZiZxhOU8Ey0Q=
```
