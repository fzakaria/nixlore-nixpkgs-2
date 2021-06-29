From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-option: remove if `nix.package` is unstable
Date: Tue, 29 Jun 2021 17:36:51 +0000
Message-ID: <128643.c870787886@nixpkgs.nixlore.dev>
In-Reply-To: <128643@nixpkgs.nixlore.dev>
References: <128643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128643#issuecomment-870787886
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I didn't notice I had an extra copy of nix around until I patched libeditline and suddenly found I was compiling 2 copies of nix. Thanks for the fix, though as bew said, it probably should check both to cover the cases where people do overlay `nix` instead of using `nix.package`.

with how nixos modules work, the `config.pkgs` package set will have any overlay applied to them.
