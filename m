From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: use upstream systemd service config.
Date: Sun, 01 Nov 2020 01:06:21 +0000
Message-ID: <102202.c720010545@nixpkgs.nixlore.dev>
In-Reply-To: <102202@nixpkgs.nixlore.dev>
References: <102202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102202#issuecomment-720010545
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also the maintainer of the upstream unit, so using it as close to as-is as possible SGTM. We don't have a build system upstream that handles install prefixes though, the systemd unit is just what we use to generate .deb and .rpm packages. That said, I can adjust things in the tailscale derivation rather than the nixos module, so that the module doesn't need any further tweaks. I'll update this PR with fixes to the package and module, thanks for the guidance!
