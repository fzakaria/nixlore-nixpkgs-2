From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] legendary-gl: 0.20.1 -> 0.20.6
Date: Sat, 30 Jan 2021 20:15:23 +0000
Message-ID: <110823.rc567309379@nixpkgs.nixlore.dev>
In-Reply-To: <110823.patch.f66079ba64af@nixpkgs.nixlore.dev>
References: <110823@nixpkgs.nixlore.dev> <110823.patch.f66079ba64af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110823#discussion_r567309379
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/legendary-gl/default.nix b/pkgs/games/legendary-gl/default.nix
> @@ -7,23 +7,27 @@
> [...]
> +    sha256 = "1v6jbnasz2ilcafs6qyl6na4a8cxy2lgwr0hqsja6d846rfqa8ad";
>    };
>  
>    propagatedBuildInputs = [ requests ];
>  
>    disabled = pythonOlder "3.8";
>  
> +  doCheck = false;

Even though legendary-gl does not define any tests, I would still prefer to leave doCheck as-is. For now, it doesn't make a difference, and if they ever add tests in the future, we're already in the right place.

Otherwise LGTM!
