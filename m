From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jupyter: fix missing logos in the default kernel
Date: Wed, 17 Aug 2022 13:39:37 +0000
Message-ID: <134870.c1218024582@nixpkgs.nixlore.dev>
In-Reply-To: <134870@nixpkgs.nixlore.dev>
References: <134870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134870#issuecomment-1218024582
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works:

``` bash
$ ls -lR /nix/store/5i920558b4kzk8iad97z780faxsqxa4k-jupyter-kernels
/nix/store/5i920558b4kzk8iad97z780faxsqxa4k-jupyter-kernels:
total 0
dr-xr-xr-x 3 smancill admin 96 Dec 31  1969 kernels

/nix/store/5i920558b4kzk8iad97z780faxsqxa4k-jupyter-kernels/kernels:
total 0
dr-xr-xr-x 5 smancill admin 160 Dec 31  1969 python3

/nix/store/5i920558b4kzk8iad97z780faxsqxa4k-jupyter-kernels/kernels/python3:
total 4
-r--r--r-- 1 smancill admin 489 Dec 31  1969 kernel.json
lrwxr-xr-x 1 smancill admin 126 Dec 31  1969 logo-32x32.png -> /nix/store/sa9wkdh8p1ivf8z38s8xc94srf1pzl3j-python3-3.10.6-env/lib/python3.10/site-packages/ipykernel/resources/logo-32x32.png
lrwxr-xr-x 1 smancill admin 126 Dec 31  1969 logo-64x64.png -> /nix/store/sa9wkdh8p1ivf8z38s8xc94srf1pzl3j-python3-3.10.6-env/lib/python3.10/site-packages/ipykernel/resources/logo-64x64.png
```
