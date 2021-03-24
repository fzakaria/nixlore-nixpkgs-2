From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.pyxbe: init at 0.0.2, python3Packages.angr: init at 9.0.5739
Date: Wed, 24 Mar 2021 22:21:48 +0000
Message-ID: <112434.c806223078@nixpkgs.nixlore.dev>
In-Reply-To: <112434@nixpkgs.nixlore.dev>
References: <112434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112434#issuecomment-806223078
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does work given the simple change

```
  postPatch = ''
    substituteInPlace pyvex_c/Makefile --replace 'CC=gcc' 'CC=clang'
  '';
```
