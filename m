From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] microbin: add service
Date: Sun, 24 Sep 2023 09:56:57 +0000
Message-ID: <251996.c1732534862@nixpkgs.nixlore.dev>
In-Reply-To: <251996@nixpkgs.nixlore.dev>
References: <251996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251996#issuecomment-1732534862
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tomfitzhenry can you check if it's fine now? It could be more minimal by getting rid of the envFile like here https://github.com/NixOS/nixpkgs/blob/85d77bc124df88efe65d0e8879ac55be1bd61d7f/nixos/modules/services/monitoring/uptime-kuma.nix
but then things like MICROBIN_PORT would have to be explicitly set as strings which kinda stinks imo 😕
