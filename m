From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audacity: 3.1.3 -> 3.2.1, add aarch64-darwin support
Date: Fri, 07 Oct 2022 15:35:33 +0000
Message-ID: <194937.rc990218675@nixpkgs.nixlore.dev>
In-Reply-To: <194937.patch.4836d085e453@nixpkgs.nixlore.dev>
References: <194937@nixpkgs.nixlore.dev> <194937.patch.4836d085e453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194937#discussion_r990218675
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/audacity/default.nix b/pkgs/applications/audio/audacity/default.nix
> @@ -149,10 +151,7 @@ in stdenv.mkDerivation rec {
>      libsepol
>      libuuid
>      util-linux
> -    wxGTK'
> -    wxGTK'.gtk
>    ] ++ optionals stdenv.isDarwin [
> -    wxmac'

Do you still need Cocoa if you drop wxmac?
