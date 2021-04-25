From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GTK build broken referring to cairo-xlib under unknown circumstances
Date: Sun, 25 Apr 2021 16:39:06 +0000
Message-ID: <119841.c826352616@nixpkgs.nixlore.dev>
In-Reply-To: <119841@nixpkgs.nixlore.dev>
References: <119841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119841#issuecomment-826352616
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, having looked at https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/no-x-libs.nix , this makes a lot more sense. I'm using the netboot-minimal module which sets noXlibs to true via the profile module: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/profiles/minimal.nix
