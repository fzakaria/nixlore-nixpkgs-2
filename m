From: "ylh" <ylh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] depotdownloader: unbreak on aarch64-darwin
Date: Sun, 09 Apr 2023 00:35:43 +0000
Message-ID: <225323.c1501007418@nixpkgs.nixlore.dev>
In-Reply-To: <225323@nixpkgs.nixlore.dev>
References: <225323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225323#issuecomment-1501007418
X-GitHub-Login: ylh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

.NET stuff is known to still misbehave under darwin sandboxing: https://github.com/NixOS/nixpkgs/pull/176000#issuecomment-1146488579

still can't reproduce the failure you saw, though, even after copying your nix settings at https://github.com/babbaj/nix-config/blob/master/nix.nix. fwiw, ofborg seemed to build it just fine. what OS version did you run `nix build` on?
