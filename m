From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt5.qt3d: build failure on x86_64-linux as of `fc5eb7ea28b`
Date: Sun, 15 Jan 2023 01:53:55 +0000
Message-ID: <210801.c1383021753@nixpkgs.nixlore.dev>
In-Reply-To: <210801@nixpkgs.nixlore.dev>
References: <210801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210801#issuecomment-1383021753
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The referenced file is indeed missing from source:
```
src/3rdparty/assimp/
├── CHANGES
├── CREDITS
├── LICENSE
├── LICENSE_Open3DGC.txt
├── LICENSE_irrxml.txt
├── LICENSE_unzip.txt
├── LICENSE_utf8cpp.txt
├── LICENSE_zip.txt
├── assimp.pri
├── assimp_dependency.pri
├── config.h
├── qt_attribution.json
├── revision.h
├── src
└── unzip
    └── unzip.h
```
~~Could be upstream issue.~~
Our fetcher should include submodules.
