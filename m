From: "Rovanion" <Rovanion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/slurm: expose to path config files
Date: Mon, 15 Mar 2021 10:54:28 +0000
Message-ID: <115839.c799322129@nixpkgs.nixlore.dev>
In-Reply-To: <115839@nixpkgs.nixlore.dev>
References: <115839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115839#issuecomment-799322129
X-GitHub-Login: Rovanion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried this patch on the code in #112010 and it seems to work. I can access the path through `config.services.slurm.etcSlurm`.

It would great to have this patch merged so that my PR can be merged after its been patched to use this new config option.
