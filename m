From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] steam: many fixes
Date: Tue, 22 Feb 2022 13:19:05 +0000
Message-ID: <157907.rc811936403@nixpkgs.nixlore.dev>
In-Reply-To: <157907@nixpkgs.nixlore.dev>
References: <157907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157907#discussion_r811936403
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1136,6 +1136,7 @@ mapAliases ({
>    squid4 = squid;  # added 2019-08-22
>    sshfsFuse = sshfs-fuse; # added 2016-09
>    stanchion = throw "Stanchion was part of riak-cs which is not maintained anymore"; # added 2020-10-14
> +  steam-run-native = throw "steam-run-native has been removed as it's now the same as steam-run"; # added 2022-02-21

Why not just alias to `steam-run`?
