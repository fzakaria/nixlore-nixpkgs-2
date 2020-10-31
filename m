From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/samba: Requires shares to be mounted
Date: Sat, 31 Oct 2020 09:44:11 +0000
Message-ID: <99065.c719910474@nixpkgs.nixlore.dev>
In-Reply-To: <99065@nixpkgs.nixlore.dev>
References: <99065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99065#issuecomment-719910474
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

However, I take back my approval. Since:

https://github.com/NixOS/nixpkgs/blob/8cab21b48b46086d5240dcee4dd018cb4a78c074/nixos/modules/services/network-filesystems/samba.nix#L59

This is missing from the `samba-smbd.service` now.
