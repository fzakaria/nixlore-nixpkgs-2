From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackvoxel: init at 2.5
Date: Wed, 06 Sep 2023 13:03:48 +0000
Message-ID: <242445.rc1317252470@nixpkgs.nixlore.dev>
In-Reply-To: <242445.rc1305958114@nixpkgs.nixlore.dev>
References: <242445@nixpkgs.nixlore.dev> <242445.rc1305958114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242445#discussion_r1317252470
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/blackvoxel/default.nix b/pkgs/games/blackvoxel/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +, imagemagick # for icon for desktop item
> +, glew110
> +, SDL
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "blackvoxel";
> +  version = "2.50";

Ah right. To be sure I checked again https://github.com/Blackvoxel/Blackvoxel/releases/tag/2.5 to see if they mention 2.50 and they don't, same for https://www.blackvoxel.com/view.php?node=1758 ... But the download page https://www.blackvoxel.com/view.php?node=1541 says 2.50 and 2.42 ...
Looking also at "news" at https://www.blackvoxel.com/view.php?node=22 it looks like they like to mix versions. 2.1, 2.20, 2.40, 2.5 ...

I suppose the conclusion is that since they aren't themselves consistent in their versioning on their website, let's just use the github tag and spare ourselves pain.
