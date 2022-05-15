From: "MMesch" <MMesch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Openmodelica fails to simulate because of GLIBC mismatch
Date: Sun, 15 May 2022 12:35:06 +0000
Message-ID: <173138.c1126929745@nixpkgs.nixlore.dev>
In-Reply-To: <173138@nixpkgs.nixlore.dev>
References: <173138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173138#issuecomment-1126929745
X-GitHub-Login: MMesch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this maybe a flake problem? I can run it fine with `nix-shell -I nixpkgs=channel:nixos-21.11 -p openmodelica.combined --command "OMEdit"`.
