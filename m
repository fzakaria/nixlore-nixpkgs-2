From: "rbrewer123" <rbrewer123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: burpsuite - Failed to load module "canberra-gtk-module" and bump version to 2023.10
Date: Fri, 17 Nov 2023 21:22:30 +0000
Message-ID: <253521.c1817123889@nixpkgs.nixlore.dev>
In-Reply-To: <253521@nixpkgs.nixlore.dev>
References: <253521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253521#issuecomment-1817123889
X-GitHub-Login: rbrewer123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a little further by installing `libcanberra-gtk3` and running `GTK_PATH=/nix/store/...-libcanberra-0.30/lib/gtk-3.0 burpsuite`
