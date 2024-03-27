From: "boustanihani" <boustanihani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Postman cannot be downloaded from nixpkgs.
Date: Wed, 27 Mar 2024 01:15:59 +0000
Message-ID: <259147.c2021747146@nixpkgs.nixlore.dev>
In-Reply-To: <259147@nixpkgs.nixlore.dev>
References: <259147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259147#issuecomment-2021747146
X-GitHub-Login: boustanihani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting the fllowing error on NixOS 23.11

```
building '/nix/store/wivdcvbharqx3nmiwwh9g0jml2fjvqrm-postman-10.18.6.tar.gz.drv'...

trying https://dl.pstmn.io/download/version/10.18.6/linux64
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download postman-10.18.6.tar.gz from any mirror
error: builder for '/nix/store/wivdcvbharqx3nmiwwh9g0jml2fjvqrm-postman-10.18.6.tar.gz.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/7s63l9kjkvnbpkp1xp8slzrj4xad6hda-postman-10.18.6.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1nf6mrwx77dj9z54iqjkk0wqk9vfrj78-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yn9pqmdfajydiw4i1lc6d7biag5cvm11-nixos-system-i7-3770S-23.11.5541.56528ee42526.drv' failed to build

```
![Bildschirmfoto vom 2024-03-27 02-13-37](https://github.com/NixOS/nixpkgs/assets/4227548/ce4e8d9f-1327-4f8c-b19e-dd046484f1b5)
