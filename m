From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcord-vencord: override electron to use electron_24
Date: Sat, 23 Sep 2023 21:27:19 +0000
Message-ID: <255802.rc1335069436@nixpkgs.nixlore.dev>
In-Reply-To: <255802.rc1334366410@nixpkgs.nixlore.dev>
References: <255802@nixpkgs.nixlore.dev> <255802.rc1334366410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255802#discussion_r1335069436
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/default.nix b/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/default.nix
> @@ -2,9 +2,12 @@
>  , substituteAll
>  , lib
>  , vencord-web-extension
> +, electron_24

Good idea. That will be better than just doing `electron_25 = electron_24` if Webcord maintainers are alright with it. But I will approve the changes anyway(after removing the let in) since the point of this PR is to just override the electron version to something else like in previous commits.
