From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powershell: 7.1.0 -> 7.1.1
Date: Wed, 20 Jan 2021 22:32:40 +0000
Message-ID: <110208.rc561351064@nixpkgs.nixlore.dev>
In-Reply-To: <110208.patch.d5c35de430b1@nixpkgs.nixlore.dev>
References: <110208@nixpkgs.nixlore.dev> <110208.patch.d5c35de430b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110208#discussion_r561351064
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/powershell/default.nix b/pkgs/shells/powershell/default.nix
> @@ -5,7 +5,7 @@ let platformString = if stdenv.isDarwin then "osx"
>                       else if stdenv.isLinux then "linux"
>                       else throw "unsupported platform";
>      platformSha = if stdenv.isDarwin then "0zv02h3njphrs8kgmicy7w40mmhmigdfl38f2dpwrs6z67f8vrm2"

I think darwin needs an hash update.
