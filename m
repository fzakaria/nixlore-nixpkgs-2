From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/plasma5: make it run using systemd and wayland
Date: Tue, 10 Aug 2021 16:26:15 +0000
Message-ID: <117102.c896128107@nixpkgs.nixlore.dev>
In-Reply-To: <117102@nixpkgs.nixlore.dev>
References: <117102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117102#issuecomment-896128107
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     7\. GTK applications are not themed correctly.

Actually, I think this is due to using systemd and not Wayland. systemd will not run our custom scripts for setting the default theme. Plasma should use the corresponding NixOS options to set the default theme instead.
