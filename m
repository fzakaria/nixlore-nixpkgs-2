From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: mpv_inhibit_gnome as part of mpv
Date: Thu, 16 Feb 2023 09:35:53 +0000
Message-ID: <216455.c1432789640@nixpkgs.nixlore.dev>
In-Reply-To: <216455@nixpkgs.nixlore.dev>
References: <216455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216455#issuecomment-1432789640
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This workaround cites GNOME, it is mostly tied to GNOME Wayland and there is some failure of communication between them - mpv and gnome are not implementing a common layer.

I am not convinced about how to solve this besides documenting the issue and the workaround. Forcing the installation of a plugin does not feel right.

How precisely other distros solved it?
