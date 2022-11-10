From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] stdenvBootstrapTools: fix cycle on aarch64-darwin
Date: Thu, 10 Nov 2022 06:51:13 +0000
Message-ID: <196909.c1309847970@nixpkgs.nixlore.dev>
In-Reply-To: <196909@nixpkgs.nixlore.dev>
References: <196909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196909#issuecomment-1309847970
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error message changed, but it's still failing on Hydra:
https://hydra.nixos.org/build/197835103
