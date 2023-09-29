From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.05] teams: mark as insecure (linux)
Date: Fri, 29 Sep 2023 12:22:07 +0000
Message-ID: <257994.rc1341300232@nixpkgs.nixlore.dev>
In-Reply-To: <257994.rc1341271263@nixpkgs.nixlore.dev>
References: <257994@nixpkgs.nixlore.dev> <257994.rc1341271263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257994#discussion_r1341300232
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/teams/default.nix b/pkgs/applications/networking/instant-messengers/teams/default.nix
> @@ -39,6 +39,13 @@ let
>      license = licenses.unfree;
>      maintainers = with maintainers; [ liff tricktron ];
>      platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-darwin" ];

These are CVEs inherited from the outdated Electron Version (10.4.7, Chrome 85.something).
The Mac app is still maintained and at a much higher version.
(version History for Mac: https://learn.microsoft.com/en-us/officeupdates/teams-app-versioning)
