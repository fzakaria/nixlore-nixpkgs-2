From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] legendary-gl: 0.20.1 -> 0.20.6
Date: Sun, 31 Jan 2021 18:34:23 +0000
Message-ID: <110823.rc567465588@nixpkgs.nixlore.dev>
In-Reply-To: <110823.rc567309458@nixpkgs.nixlore.dev>
References: <110823@nixpkgs.nixlore.dev> <110823.rc567309458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110823#discussion_r567465588
X-GitHub-Login: SuperSandro2000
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

This should be set so that tests are no unexpectedly executed on an update. I actively check logs for zero tests run and advice people to turn them off.
