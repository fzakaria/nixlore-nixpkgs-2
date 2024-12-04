From: "JonnieCache" <JonnieCache@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager's nm-online kills nixos-rebuild
Date: Wed, 04 Dec 2024 13:09:33 +0000
Message-ID: <180175.c2517303641@nixpkgs.nixlore.dev>
In-Reply-To: <180175@nixpkgs.nixlore.dev>
References: <180175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180175#issuecomment-2517303641
X-GitHub-Login: JonnieCache
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also still experiencing this with tailscaled on nixpkgs unstable `bc947f541ae55e999ffdb4013441347d83b00feb` (I think that's the right sha.)

If I stop the tailscaled unit I can then rebuild OK, and the service comes back up again.
