From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] GNOME 3.38
Date: Mon, 21 Sep 2020 20:05:22 +0000
Message-ID: <98316.c696342892@nixpkgs.nixlore.dev>
In-Reply-To: <98316@nixpkgs.nixlore.dev>
References: <98316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98316#issuecomment-696342892
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar I think we should manage all gnome related patches with `git-series`, I've done this for https://github.com/NixOS/nixpkgs/blob/169486a538f6f31c42c6e3cfad459e471a9bdf39/pkgs/desktops/gnome-3/core/gnome-initial-setup/0001-fix-paths.patch and other patches for nixpkgs. It in a line *similar* to how debian uses quilt. I've found it to help me regenerate patches a lot faster https://github.com/git-series/git-series/#overview-of-commands.
