From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to realize renderer of type 'GskGLRenderer' for surface 'GdkWaylandToplevel' on non-NixOS systems
Date: Fri, 09 Aug 2024 04:38:01 +0000
Message-ID: <244459.c2277137663@nixpkgs.nixlore.dev>
In-Reply-To: <244459@nixpkgs.nixlore.dev>
References: <244459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244459#issuecomment-2277137663
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no 3d acceleration for applications installed via nix-env on non-nixos systems. Probably you need to use nixGL to fix this issue.
