From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo: 1.18.0-rc1-1 -> 1.18.2-0
Date: Thu, 19 Jan 2023 13:00:09 +0000
Message-ID: <208623.c1396938490@nixpkgs.nixlore.dev>
In-Reply-To: <208623@nixpkgs.nixlore.dev>
References: <208623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208623#issuecomment-1396938490
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated PR. The previous build variant no longer works.
```
forgejo> unpacking sources
forgejo> unpacking source archive /nix/store/9gsfc4nnb1hyrbmrffcdsrx81492idj2-forgejo-src-1.18.1-0.tar.gz
forgejo> source root is forgejo-src-1.18.1-0
forgejo> setting SOURCE_DATE_EPOCH to timestamp 1674007332 of file forgejo-src-1.18.1-0/vendor/xorm.io/xorm/tags/tag.go
forgejo> patching sources
forgejo> applying patch /nix/store/d8z8lzd6kqi4m6qv86nlsw0ylzvd5l6g-static-root-path.patch
forgejo> patching file modules/setting/setting.go
forgejo> Hunk #1 succeeded at 809 (offset 142 lines).
forgejo> configuring
forgejo> building
forgejo> Building subPackage code.gitea.io/gitea
forgejo> # code.gitea.io/gitea
forgejo> usage: link [options] main.o
forgejo>   -B note
forgejo>        add an ELF NT_GNU_BUILD_ID note when using ELF
forgejo>   -E entry
forgejo>        set entry symbol name
forgejo>   -H type
forgejo>        set header type
forgejo>   -I linker
forgejo>        use linker as ELF dynamic linker

```
