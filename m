From: "ryuheechul" <ryuheechul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rancher Desktop : Provides container management and Kubernetes on the desktop.
Date: Wed, 14 May 2025 00:04:45 +0000
Message-ID: <196440.c2878219101@nixpkgs.nixlore.dev>
In-Reply-To: <196440@nixpkgs.nixlore.dev>
References: <196440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196440#issuecomment-2878219101
X-GitHub-Login: ryuheechul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case someone else is impatient to run it on NixOS (even with non-nix way), the workaround that I found so far (on NixOS) is to install rancher-desktop on a fedora (other distro should work too I guess) container via distrobox and export it via `distrobox-export`. I verified that it runs and responds to `docker ps` (within the distrobox container) but have not used much more than that just yet.
