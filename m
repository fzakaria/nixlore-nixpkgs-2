From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.nautilus: use the gtk4 FileChooser settings schema (fixes crash-on-start)
Date: Tue, 25 Oct 2022 19:11:29 +0000
Message-ID: <195985.c1291019915@nixpkgs.nixlore.dev>
In-Reply-To: <195985@nixpkgs.nixlore.dev>
References: <195985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195985#issuecomment-1291019915
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @jtojnar , I joined the room. I'm thinking it could be because the [icon theme I use](https://github.com/NixOS/nixpkgs/blob/master/pkgs/data/icons/beauty-line-icon-theme/default.nix) is based on gtk3, so it may conflict with nautilus' gtk4? And the [theme I use](https://github.com/NixOS/nixpkgs/blob/master/pkgs/data/themes/juno/default.nix) only refers to `gtk-engine-murrine`, but I'm not very familiar with these terms.
