From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bcc: 0.24.0 -> 0.25.0; bpftrace: 0.15.0 -> 0.16.0
Date: Thu, 01 Sep 2022 08:05:10 +0000
Message-ID: <189078.c1233902098@nixpkgs.nixlore.dev>
In-Reply-To: <189078@nixpkgs.nixlore.dev>
References: <189078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189078#issuecomment-1233902098
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It appears that bpftrace patches no longer applies: https://logs.nix.ci/?attempt_id=ab0981dc-bf6d-478a-a0b7-82fad974f116&key=nixos%2Fnixpkgs.189078

ah, I had missed the binutils patch had already been merged as I'm on slightly older tree to spare my tiny nix-store disk for tests... And it obviously didn't merge conflict... Thanks for the heads up.

Also made me take another look and we no longer need the mass rename for man pages, and quite some more cleanup was possible so here's an update for this.

I've never looked at `linuxPackages.oci-seccomp-bpf-hook` before, I'll check what changed later tonight.
