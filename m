From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-build-vms: use `pkgs.qemu` for virtualisation
Date: Fri, 23 Oct 2020 17:16:23 +0000
Message-ID: <101473.c715468969@nixpkgs.nixlore.dev>
In-Reply-To: <101473@nixpkgs.nixlore.dev>
References: <101473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101473#issuecomment-715468969
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not too familiar with this tool. Is `nixos-build-vms`  purpose to build testing machines or any network of NixOS VMs (in production)? If it's the latter, then perhaps it shouldn't be using `nixos/lib/testing-python.nix`.

In any case, I think it would be better if `testing-python.nix` would take an `interactive` option, to make more obvious what's going on.
