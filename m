From: "0x57e11a" <0x57e11a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Sat, 12 Dec 2026 23:18:12 +0000
Message-ID: <552103.c7661853181@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-7661853181
X-GitHub-Login: 0x57e11a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [...]
> ```nix
> services.stalwart = {
>     [...]
>     package = pkgs.stalwart-enterprise;
> [...]
> ```

is this an overridden package? search.nixos.org shows `stalwart-enterprise` version as 0.15.5, even on unstable
