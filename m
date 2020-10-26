From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: appimage-run can't run appimages containing /bin/sh
Date: Mon, 26 Oct 2020 05:57:56 +0000
Message-ID: <101137.c716322947@nixpkgs.nixlore.dev>
In-Reply-To: <101137@nixpkgs.nixlore.dev>
References: <101137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101137#issuecomment-716322947
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we need `/bin/sh` in some of the fhsUserenv's in `nixpkgs/pkgs/build-support/appimage/default.nix`?
