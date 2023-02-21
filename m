From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: More meta pkg config modules
Date: Tue, 21 Feb 2023 02:15:29 +0000
Message-ID: <216096.c1437767598@nixpkgs.nixlore.dev>
In-Reply-To: <216096@nixpkgs.nixlore.dev>
References: <216096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216096#issuecomment-1437767598
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was because of the switch to overlay-style `mkDerivation` + `with lib`: https://github.com/NixOS/nixpkgs/blob/2d84e9d64687110e21b6867ac7a058155f6f9a9e/pkgs/misc/jackaudio/default.nix#L30-L39

This should be switched to `finalAttrs.version`.
