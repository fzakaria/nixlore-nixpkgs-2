From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audiobookshelf: init at 2.2.15
Date: Sun, 29 Jan 2023 19:51:58 +0000
Message-ID: <213265.rc1090042176@nixpkgs.nixlore.dev>
In-Reply-To: <213265.rc1090002822@nixpkgs.nixlore.dev>
References: <213265@nixpkgs.nixlore.dev> <213265.rc1090002822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213265#discussion_r1090042176
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/tone/default.nix b/pkgs/applications/audio/tone/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +let
> +  nugetSource = linkFarmFromDrvs "nuget-packages" (
> +    import ./nuget-deps.nix { inherit fetchNuGet; }
> +  );
> +
> +in buildDotnetModule rec {
> +  pname = "tone";
> +  baseName = pname;

Copied it from another dotnet derivation, I don't think so
