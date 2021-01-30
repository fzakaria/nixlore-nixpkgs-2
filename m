From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libwebsockets: enable 4.1.x series
Date: Sat, 30 Jan 2021 23:09:29 +0000
Message-ID: <111355.rc567334135@nixpkgs.nixlore.dev>
In-Reply-To: <111355.patch.5ae16951b7c9@nixpkgs.nixlore.dev>
References: <111355@nixpkgs.nixlore.dev> <111355.patch.5ae16951b7c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111355#discussion_r567334135
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5954,7 +5954,8 @@ in
>    inherit (callPackages ../development/libraries/libwebsockets { })
>      libwebsockets_3_1

can we drop 3.1 or 3.2?
