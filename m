From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use `~/.xsession` unless some other session type is explicitly enabled in `configuration.nix`
Date: Fri, 28 Jul 2023 18:42:44 +0000
Message-ID: <177555.c1656172388@nixpkgs.nixlore.dev>
In-Reply-To: <177555@nixpkgs.nixlore.dev>
References: <177555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177555#issuecomment-1656172388
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the hint. It seems that there's a `none.nix` file for the [desktop](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/desktop-managers/none.nix) and [window](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/window-managers/none.nix) manager module. I think this module automatically sets a `none` entry for the `{window,desktop}Manager.session`.
