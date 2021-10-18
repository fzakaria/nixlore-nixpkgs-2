From: "evrim" <evrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-daemon systemd unit security
Date: Mon, 18 Oct 2021 16:15:49 +0000
Message-ID: <141991.c945939507@nixpkgs.nixlore.dev>
In-Reply-To: <141991@nixpkgs.nixlore.dev>
References: <141991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141991#issuecomment-945939507
X-GitHub-Login: evrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c Honestly, I am not sure, never met such an omnipotent daemon. Nevertheless, I believe it is possible to start with an adversary with rw access to nix-daemon.socket similar to docker.

I have doubts, is that true? I mean the capabilities of nix-daemon should be separate, no?
