From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] invidious: unstable-2021-11-08 -> unstable-2022-03-16
Date: Sat, 12 Mar 2022 11:41:49 +0000
Message-ID: <150898.rc825289059@nixpkgs.nixlore.dev>
In-Reply-To: <150898.patch.268c01cef1d5@nixpkgs.nixlore.dev>
References: <150898@nixpkgs.nixlore.dev> <150898.patch.268c01cef1d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150898#discussion_r825289059
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/invidious/default.nix b/pkgs/servers/invidious/default.nix
> @@ -8,17 +8,16 @@ let
>    #  * shards.nix (by running `crystal2nix` in invidious’ source tree)
>    #  * If the lsquic.cr dependency changed: lsquic in lsquic.nix (version, sha256)
>    #  * If the lsquic version changed: boringssl' in lsquic.nix (version, sha256)

I think this should be changed to reflect that the versions/hashes are now stored in a separate file (and no longer in `lsquic.nix` or `default.nix`).
