From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] path-of-building: init at 2.28.0-unstable-2023-04-09
Date: Tue, 11 Apr 2023 10:02:49 +0000
Message-ID: <225391.rc1162585957@nixpkgs.nixlore.dev>
In-Reply-To: <225391.rc1162506567@nixpkgs.nixlore.dev>
References: <225391@nixpkgs.nixlore.dev> <225391.rc1162506567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225391#discussion_r1162585957
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/path-of-building/default.nix b/pkgs/games/path-of-building/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Offline build planner for Path of Exile";
> +    homepage = "https://pathofbuilding.community/";
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.k900 ];
> +    mainProgram = "pobfrontend";

I guess. I don't think upstream cares about Darwin either.
