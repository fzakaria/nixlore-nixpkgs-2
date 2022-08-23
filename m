From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Heroic Game Launcher repackaging
Date: Tue, 23 Aug 2022 09:39:57 +0000
Message-ID: <187960.rc952389493@nixpkgs.nixlore.dev>
In-Reply-To: <187960.rc952371359@nixpkgs.nixlore.dev>
References: <187960@nixpkgs.nixlore.dev> <187960.rc952371359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187960#discussion_r952389493
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/heroic/fhsenv.nix b/pkgs/games/heroic/fhsenv.nix
> @@ -0,0 +1,98 @@
> [...]
> +  runScript = "heroic";
> +
> +  targetPkgs = pkgs: with pkgs; [
> +    heroic-unwrapped
> +
> +    gnugrep
> +    gnused
> +    gnutar

Fixed.
