From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maubot: init at 0.4.1
Date: Tue, 05 Sep 2023 18:09:53 +0000
Message-ID: <243047.rc1316233009@nixpkgs.nixlore.dev>
In-Reply-To: <243047.rc1315434024@nixpkgs.nixlore.dev>
References: <243047@nixpkgs.nixlore.dev> <243047.rc1315434024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243047#discussion_r1316233009
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/maubot/default.nix b/pkgs/tools/networking/maubot/default.nix
> @@ -0,0 +1,134 @@
> [...]
> +
> +    patches = [
> +      # add entry point - https://github.com/maubot/maubot/pull/146
> +      (fetchpatch {
> +        url = "https://github.com/maubot/maubot/commit/283f0a3ed5dfae13062b6f0fd153fbdc477f4381.patch";
> +        sha256 = "0yn5357z346qzy5v5g124mgiah1xsi9yyfq42zg028c8paiw8s8x";
> +      })
> +      ./allow-building-plugins-from-nix-store.patch

It isn't needed yet, I plan to use it for building Maubot plugins in a future commit
