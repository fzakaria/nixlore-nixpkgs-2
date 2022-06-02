From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-x11: Package nvidia-bug-report.sh
Date: Thu, 02 Jun 2022 20:38:56 +0000
Message-ID: <172739.c1145319627@nixpkgs.nixlore.dev>
In-Reply-To: <172739@nixpkgs.nixlore.dev>
References: <172739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172739#issuecomment-1145319627
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try ``nix-build -A linuxPackages.nvidia_x11.bin``

---

Also this horrible script should be converted to a nix file instead of sourcing stdenv.
