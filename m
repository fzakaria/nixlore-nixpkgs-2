From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goredo: 1.21.0 -> 1.30.0
Date: Thu, 27 Apr 2023 17:21:05 +0000
Message-ID: <220687.rc1179479854@nixpkgs.nixlore.dev>
In-Reply-To: <220687.patch.f7191497332e@nixpkgs.nixlore.dev>
References: <220687@nixpkgs.nixlore.dev> <220687.patch.f7191497332e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220687#discussion_r1179479854
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/goredo/default.nix b/pkgs/development/tools/build-managers/goredo/default.nix
> @@ -50,6 +53,7 @@ buildGoModule rec {
>    outputs = [ "out" "info" ];
>  
>    meta = with lib; {
> +    outputsToInstall = [ "out" "info" ];

Do we really need info files all the time?
