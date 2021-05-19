From: "ptman" <ptman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: innernet (open-source, Rust, tailscale-alternative)
Date: Wed, 19 May 2021 07:32:26 +0000
Message-ID: <118005.c843829109@nixpkgs.nixlore.dev>
In-Reply-To: <118005@nixpkgs.nixlore.dev>
References: <118005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118005#issuecomment-843829109
X-GitHub-Login: ptman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had to set `networking.wireguard.enable = true;` to get the kernel modules needed by innernet. Maybe this is something that could be fixed with a dependency?
