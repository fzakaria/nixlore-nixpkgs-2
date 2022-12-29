From: "delan" <delan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osu-lazer-bin: init at 2022.1228.0
Date: Thu, 29 Dec 2022 15:32:15 +0000
Message-ID: <208236.rc1059016321@nixpkgs.nixlore.dev>
In-Reply-To: <208236.rc1059012894@nixpkgs.nixlore.dev>
References: <208236@nixpkgs.nixlore.dev> <208236.rc1059012894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208236#discussion_r1059016321
X-GitHub-Login: delan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/osu-lazer/default.nix b/pkgs/games/osu-lazer/default.nix
> @@ -77,7 +77,7 @@ buildDotnetModule rec {
>    })];
>  
>    meta = with lib; {
> -    description = "Rhythm is just a *click* away";
> +    description = "Rhythm is just a *click* away (no score submission or multiplayer)";

removed in 411cdf44e0184556543183c697f8abb1184aa73d
