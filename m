From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libwebsockets: enable 4.1.x series
Date: Sun, 31 Jan 2021 08:50:24 +0000
Message-ID: <111355.rc567391482@nixpkgs.nixlore.dev>
In-Reply-To: <111355.rc567334135@nixpkgs.nixlore.dev>
References: <111355@nixpkgs.nixlore.dev> <111355.rc567334135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111355#discussion_r567391482
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5954,7 +5954,8 @@ in
>    inherit (callPackages ../development/libraries/libwebsockets { })
>      libwebsockets_3_1

3.1 is still used by mosquitto. Also, for the 2.x release (#110863).
