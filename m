From: "nickfraser" <nickfraser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] tremor: fix src link
Date: Sun, 27 Dec 2020 16:31:45 +0000
Message-ID: <107678.c751488184@nixpkgs.nixlore.dev>
In-Reply-To: <107678@nixpkgs.nixlore.dev>
References: <107678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107678#issuecomment-751488184
X-GitHub-Login: nickfraser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone else (like myself) who still need to be able build 20.03 packages. You can use [my fork](https://github.com/nickfraser/nixpkgs). You can add this as a channel (I believe, I haven't actually tested this) as follows:

```bash
nix-channel --add https://github.com/nickfraser/nixpkgs/archive/nixos-20.03-small.tar.gz nicksos2003 # NicksOS, get it?
```

This also applies to #107679, #107680, #107682. I'll accept similar PRs which are required to build certain packages.
