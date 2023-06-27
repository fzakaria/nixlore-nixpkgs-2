From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME and Hyprland Incompatible on NixOS
Date: Tue, 27 Jun 2023 09:44:02 +0000
Message-ID: <239886.c1609153831@nixpkgs.nixlore.dev>
In-Reply-To: <239886@nixpkgs.nixlore.dev>
References: <239886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239886#issuecomment-1609153831
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can do that yourself with `exec-once`s. Also no, we cannot override the gnome portal with the hyprland portal, as that will render the GNOME session broken, more so than using Hyprland with the wrong portals. The best way is to avoid having both enabled at the same time.
