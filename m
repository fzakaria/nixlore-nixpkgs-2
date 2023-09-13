From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] starruler2: init at 2022-08-30
Date: Wed, 13 Sep 2023 19:17:48 +0000
Message-ID: <242480.rc1324961101@nixpkgs.nixlore.dev>
In-Reply-To: <242480.rc1324861949@nixpkgs.nixlore.dev>
References: <242480@nixpkgs.nixlore.dev> <242480.rc1324861949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242480#discussion_r1324961101
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/starruler2/default.nix b/pkgs/games/starruler2/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +      makeWrapper "${engine}/bin/starruler2" "$out/bin/starruler2" --chdir "$game"
> +    '';
> +
> +    meta = with lib; {
> +      description = "A massive-scale 4X/RTS game set in space";
> +      homepage = "https://github.com/OpenSRProject";
> +      license = with licenses; [mit cc-by-nc-20]; # Art assets are licensed as CC-BY-NC 2.0.

Then MIT would be listed twice. As far as I am aware, the `license` list is not deduplicated.
