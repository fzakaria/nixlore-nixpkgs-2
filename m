From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sudo-rs: init at 0.2.0
Date: Thu, 31 Aug 2023 06:37:29 +0000
Message-ID: <252418.c1700448027@nixpkgs.nixlore.dev>
In-Reply-To: <252418@nixpkgs.nixlore.dev>
References: <252418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252418#issuecomment-1700448027
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Options like this should be added too right?

Not necessarily, as sudo-rs aims to be a drop-in replacement for sudo. So we could just set `security.sudo.package = pkgs.sudo-rs`.
This is not currently possible yet though, since many things are not supported yet by sudo-rs.
