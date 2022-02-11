From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradle: 7.3.3 -> 7.4
Date: Fri, 11 Feb 2022 13:07:21 +0000
Message-ID: <159226.c1036196456@nixpkgs.nixlore.dev>
In-Reply-To: <159226@nixpkgs.nixlore.dev>
References: <159226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159226#issuecomment-1036196456
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All of the failed packages worked on the previous commit. Can you please investigate?

```
% nix build -f . diffoscope gscan2pdf key pdfchain pdftk
0 ~/p/nixpkgs#nixpkgs-review/1~2
8:06:35% l result*
lrwxrwxrwx 1 kevincox users 58 2022-02-11 08:06 result -> /nix/store/1d41m6qjqfxra5nywqsd8gy9l4w1kkph-diffoscope-203
lrwxrwxrwx 1 kevincox users 71 2022-02-11 08:06 result-1 -> /nix/store/w3zl97rvir2z5zb7gzkn03n7rqj0g0rp-perl5.34.0-gscan2pdf-2.12.4
lrwxrwxrwx 1 kevincox users 54 2022-02-11 08:06 result-2 -> /nix/store/kyh0p7qd2gii4avfffnmx64qzmfgcj7v-key-2.10.0
lrwxrwxrwx 1 kevincox users 60 2022-02-11 08:06 result-3 -> /nix/store/2c62zsyp82kiq8wx9wd7h3d9vcdjsyly-pdfchain-0.4.4.2
lrwxrwxrwx 1 kevincox users 55 2022-02-11 08:06 result-4 -> /nix/store/62v9r1fmm1h7pvgqwfj645phd6fszds7-pdftk-3.3.2
```
