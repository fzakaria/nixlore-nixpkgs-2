From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk4: fix FileChooserDialog with language bindings that uses dlopen
Date: Sun, 23 Apr 2023 01:37:31 +0000
Message-ID: <226239.c1518914680@nixpkgs.nixlore.dev>
In-Reply-To: <226239@nixpkgs.nixlore.dev>
References: <226239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226239#issuecomment-1518914680
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nautilus 44.1 now [requires](https://gitlab.gnome.org/GNOME/nautilus/-/commit/ee1d823737518a28eec51e330564cace3bf5fcd9) gtk 4.10.3, can we just bump gtk4 in master since it has 509 rebuild on x86_64-linux and we have pending [libadwaita bump](//github.com/NixOS/nixpkgs/pull/227702)?
