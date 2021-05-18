From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] glibc: restore version passthru
Date: Tue, 18 May 2021 19:54:32 +0000
Message-ID: <123548.c843511294@nixpkgs.nixlore.dev>
In-Reply-To: <123548@nixpkgs.nixlore.dev>
References: <123548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123548#issuecomment-843511294
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

able to build them locally

```
[12:54:14] jon@jon-desktop /home/jon/projects/nixpkgs (fix-glic-version)
$ nix-build -A elf-header-real
/nix/store/8bqlca3aj9kf5zcxr99i5d60am5k8c4c-elf-header-2.32
[12:54:17] jon@jon-desktop /home/jon/projects/nixpkgs (fix-glic-version)
$ nix-build -A libgcc
/nix/store/3n2y3jgk5gy8pdv66y4zc0r5i9smvwnh-libgcc-10.3.0
[12:54:19] jon@jon-desktop /home/jon/projects/nixpkgs (fix-glic-version)
```
