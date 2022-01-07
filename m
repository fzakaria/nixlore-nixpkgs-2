From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p4.src: fix sha256
Date: Fri, 07 Jan 2022 23:51:55 +0000
Message-ID: <153908.rc780590147@nixpkgs.nixlore.dev>
In-Reply-To: <153908.rc780589968@nixpkgs.nixlore.dev>
References: <153908@nixpkgs.nixlore.dev> <153908.rc780589968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153908#discussion_r780590147
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/p4/default.nix b/pkgs/applications/version-management/p4/default.nix
> @@ -7,7 +7,7 @@ stdenv.mkDerivation rec {
>    src = fetchurl {
>      # actually  https://cdist2.perforce.com/perforce/r21.2/bin.linux26x86_64/helix-core-server.tgz but upstream deletes releases
>      url = "https://web.archive.org/web/20211118024943/https://cdist2.perforce.com/perforce/r21.2/bin.linux26x86_64/helix-core-server.tgz";
> -    sha256 = "sha256-cmIMVek4lwVYJQbW8ziABftPZ0iIoAoSpR7cKuN4I7M=";

This is what I tried here: https://github.com/NixOS/nixpkgs/commit/446701c15529af76c28a3fe1dd21a7ebd82f43af#diff-e8a54ba497dd42c5b2fd3dcc8ee23bb21f4adadf937040970b6f29225d9b8890R9
