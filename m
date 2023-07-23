From: "woile" <woile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `darwin.linux-builder`
Date: Sun, 23 Jul 2023 07:02:14 +0000
Message-ID: <243685.c1646764140@nixpkgs.nixlore.dev>
In-Reply-To: <243685@nixpkgs.nixlore.dev>
References: <243685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243685#issuecomment-1646764140
X-GitHub-Login: woile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to run the builder in the meantime with this command:

```sh
nix run nixpkgs/nixpkgs-23.05-darwin#darwin.builder
```

the default SSH port in that version is `22`.

found it in [this discussion](https://discourse.nixos.org/t/darwin-builder-on-an-m1-mac-problems-with-mkfs-ext4/29523/6?u=woile)

these are the [docs](https://github.com/NixOS/nixpkgs/blob/master/doc/builders/special/darwin-builder.section.md) for reference.
