From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu-mainline: 844 -> 882
Date: Mon, 17 Jan 2022 23:58:17 +0000
Message-ID: <155091.rc786337452@nixpkgs.nixlore.dev>
In-Reply-To: <155091.patch.ea244615cabd@nixpkgs.nixlore.dev>
References: <155091@nixpkgs.nixlore.dev> <155091.patch.ea244615cabd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155091#discussion_r786337452
X-GitHub-Login: IvarWithoutBones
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

It looks like you didn't include the changes to `fetchFromGitHub.sha256`
