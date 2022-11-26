From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: station: Gtk-dependencies missing
Date: Sat, 26 Nov 2022 16:53:47 +0000
Message-ID: <203068.c1328079158@nixpkgs.nixlore.dev>
In-Reply-To: <203068@nixpkgs.nixlore.dev>
References: <203068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203068#issuecomment-1328079158
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are using nix on non-nixos linux, and the error message has to do with composition of textures with the gpu, so I suspect this is the generic issue that opengl does not work on non-nixos linux. See https://github.com/guibou/nixGL for a possible solution.
