From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomlcpp: 0.pre+date=2022-05-01 -> 0.pre+date=2022-06-25
Date: Sat, 03 Dec 2022 11:29:05 +0000
Message-ID: <203937.rc1038765976@nixpkgs.nixlore.dev>
In-Reply-To: <203937.rc1038535122@nixpkgs.nixlore.dev>
References: <203937@nixpkgs.nixlore.dev> <203937.rc1038535122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203937#discussion_r1038765976
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tomlcpp/default.nix b/pkgs/development/libraries/tomlcpp/default.nix
> @@ -1,26 +1,16 @@
> [...]
>  
> -  patches = [
> -    # Self-explaining
> -    ./0001-missing-headers.diff
> -  ];
> -
> -  dontConfigure = true;
> -

Done, but this line does not do much except preventing one log output.
