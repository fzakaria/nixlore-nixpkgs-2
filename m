From: "inmaldrerah" <inmaldrerah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager's nm-online kills nixos-rebuild
Date: Thu, 24 Oct 2024 07:21:28 +0000
Message-ID: <180175.c2434493691@nixpkgs.nixlore.dev>
In-Reply-To: <180175@nixpkgs.nixlore.dev>
References: <180175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180175#issuecomment-2434493691
X-GitHub-Login: inmaldrerah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe [this](https://github.com/NixOS/nixpkgs/pull/337667/commits/c52df39ef87b337afaa040a128df9014bb96cf9c) would help? (I closed because earlier I thought it was obsolete)

And I've made a small flake version for testing purpose: https://github.com/inmaldrerah/nixos-extensions

At least last time I used this, I didn't have to `systemd stop tailscaled` beforehand when tailscale was updated.
