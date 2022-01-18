From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu-mainline: 844 -> 882
Date: Tue, 18 Jan 2022 18:00:46 +0000
Message-ID: <155091.rc787019216@nixpkgs.nixlore.dev>
In-Reply-To: <155091.rc786337452@nixpkgs.nixlore.dev>
References: <155091@nixpkgs.nixlore.dev> <155091.rc786337452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155091#discussion_r787019216
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/yuzu/default.nix b/pkgs/misc/emulators/yuzu/default.nix
> @@ -4,7 +4,7 @@ let
>  in {
>    mainline = libsForQt5.callPackage ./base.nix rec {
>      pname = "yuzu-mainline";
> -    version = "844";
> +    version = "878";
>      branchName = branch;
>      src = fetchFromGitHub {

I updated the hash in the latest revision.
