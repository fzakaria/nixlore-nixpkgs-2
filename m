From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer: force root fs type
Date: Wed, 28 Jul 2021 09:54:20 +0000
Message-ID: <131760.c888175215@nixpkgs.nixlore.dev>
In-Reply-To: <131760@nixpkgs.nixlore.dev>
References: <131760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131760#issuecomment-888175215
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, not sure if this is a good idea. with mkForce there is no way to override it if you want something else as root (maybe nfs root or something like that?) maybe we should use `mkOverride 60` or something like that?
