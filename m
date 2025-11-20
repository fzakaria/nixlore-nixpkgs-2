From: "rochecompaan" <rochecompaan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: OpenZiti Tunneler
Date: Thu, 20 Nov 2025 12:39:30 +0000
Message-ID: <189696.c3557839055@nixpkgs.nixlore.dev>
In-Reply-To: <189696@nixpkgs.nixlore.dev>
References: <189696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189696#issuecomment-3557839055
X-GitHub-Login: rochecompaan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I upgraded the ziti package to the latest versions, fixed an issue where submodules caused the hashes to change, and added options for `programs.ziti.enable` and `program.ziti-edge-tunnel.enable`. Until the PR gets merged and versions are updated regularly, I'm maintaining it in a separate repo at https://github.com/rochecompaan/openziti-nix with a flake for easy inclusion in other flake-based configs. I also added a GitHub workflow to auto-update versions.
