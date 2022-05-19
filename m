From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.16.0 -> 0.23.0
Date: Thu, 19 May 2022 09:01:31 +0000
Message-ID: <157129.c1131433970@nixpkgs.nixlore.dev>
In-Reply-To: <157129@nixpkgs.nixlore.dev>
References: <157129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157129#issuecomment-1131433970
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, so ofborg does actually build per-platform, I had no idea.
https://logs.nix.ci/?key=nixos/nixpkgs.157129&attempt_id=09a7a3cd-f3f2-4073-88b1-fae059976db6
I think this may be the issue.
https://github.com/NixOS/nixpkgs/blob/cb82f16de86f12025d157a1f64a2f5ae617edf93/pkgs/development/compilers/tinygo/default.nix#L93-L96
