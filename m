From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ladybird: unstable-2022-07-20 -> unstable-2022-08-14, add nixos test
Date: Fri, 30 Sep 2022 08:31:24 +0000
Message-ID: <186990.rc984347732@nixpkgs.nixlore.dev>
In-Reply-To: <186990.rc973638099@nixpkgs.nixlore.dev>
References: <186990@nixpkgs.nixlore.dev> <186990.rc973638099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186990#discussion_r984347732
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/ladybird/default.nix b/pkgs/applications/networking/browsers/ladybird/default.nix
> @@ -8,25 +8,26 @@
> [...]
>  
>    # Remember to update `serenity` too!
>    src = fetchFromGitHub {
>      owner = "awesomekling";
>      repo = "ladybird";
> -    rev = "9e3a1f47d484cee6f23c4dae6c51750af155a8fc";
> -    hash = "sha256-1cPWpPvjM/VcVUEf2k+MvGvTgZ3Fc4LFHZCLh1wU78Y=";
> +    rev = "35a6f69d65fcdb17fb9f84247fe8caf2b49f7c7d";

Done! I also addded darwin to platforms since it's supposed to build there too (though currently it doesn't because we don't have qt6 darwin builds).

That was a nice cleanup, the .nix is a lot smaller now!

![screenshot](https://user-images.githubusercontent.com/8182846/193227602-9367b64d-4890-4c9a-8926-3d80c1681129.png)
