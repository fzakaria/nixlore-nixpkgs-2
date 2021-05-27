From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix can't build the same pinned flake after update
Date: Thu, 27 May 2021 09:03:03 +0000
Message-ID: <124558.c849466719@nixpkgs.nixlore.dev>
In-Reply-To: <124558@nixpkgs.nixlore.dev>
References: <124558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124558#issuecomment-849466719
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

check `/etc/nix/nix.conf` if it contains `sandbox-paths =` than you're impacted by the same bug 🙂
