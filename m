From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: kubernetes: 1.19.5 -> 1.20.1
Date: Mon, 01 Mar 2021 04:40:40 +0000
Message-ID: <109275.c787631169@nixpkgs.nixlore.dev>
In-Reply-To: <109275@nixpkgs.nixlore.dev>
References: <109275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109275#issuecomment-787631169
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@johanot why should `nixos` have same-PR priority as `pkgs`?  A strong argument against it is that `nixos` is only _one_ possible downstream consumer (yes, it is a _downstream_ consumer) and the longer this takes to merge the more we penalize other downstream users that do have less of a voice on this repo.
