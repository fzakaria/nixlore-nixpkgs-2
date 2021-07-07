From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] yggdrasil: add 0.4
Date: Wed, 07 Jul 2021 17:22:24 +0000
Message-ID: <129326.c875787017@nixpkgs.nixlore.dev>
In-Reply-To: <129326@nixpkgs.nixlore.dev>
References: <129326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129326#issuecomment-875787017
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why that package is failing, building it manually works:

```
% nix-build -A nixos-install-tools
/nix/store/3yq7q4pwqzgz5p58qr57d58g0hmgip1c-nixos-install-tools-21.05.git.9508a9abaa1M
```
