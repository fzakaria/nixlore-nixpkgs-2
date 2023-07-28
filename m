From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owncast: 0.0.13 -> 0.1.1
Date: Fri, 28 Jul 2023 21:40:05 +0000
Message-ID: <243867.rc1278104007@nixpkgs.nixlore.dev>
In-Reply-To: <243867.patch.413d0afd094a@nixpkgs.nixlore.dev>
References: <243867@nixpkgs.nixlore.dev> <243867.patch.413d0afd094a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243867#discussion_r1278104007
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/owncast/default.nix b/pkgs/servers/owncast/default.nix
> @@ -1,43 +1,34 @@
> [...]
> +  ,nixosTests
> +  ,ffmpeg
> +  ,makeWrapper
> +  ,system
> +}:
> +
> +let
> +  version = "0.1.1";

Why are we using a `let ...  in` statement here?
`version` is only being used a single time.
Is there any reason for this change? In my opinion it just makes the code harder to read.
