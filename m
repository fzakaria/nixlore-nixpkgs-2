From: "aviallon" <aviallon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/ananicy: add extraTypes, extraCgroups
Date: Mon, 10 Jul 2023 10:24:48 +0000
Message-ID: <242309.c1628663011@nixpkgs.nixlore.dev>
In-Reply-To: <242309@nixpkgs.nixlore.dev>
References: <242309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242309#issuecomment-1628663011
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin What about a settings style [RFC-0042](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md) config?
Then you could also have an `extraPackages` options behaving a bit like what `hardware.opengl` does, which can be used to add packages implementing ananicy rules.
You could then `buildEnv` something from each derivation's `/etc/ananicy.d`.
