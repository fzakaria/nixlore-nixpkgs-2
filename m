From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimageTools.wrapAppImage: default produced derivations to `sourceProvenance` `binaryNativeCode`
Date: Tue, 14 Jun 2022 19:55:10 +0000
Message-ID: <177308.rc897265071@nixpkgs.nixlore.dev>
In-Reply-To: <177308.patch.6095bc6eb2d3@nixpkgs.nixlore.dev>
References: <177308@nixpkgs.nixlore.dev> <177308.patch.6095bc6eb2d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177308#discussion_r897265071
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
> @@ -37,14 +37,24 @@ rec {
>    extractType2 = extract;

Is it worth trying to do some analysis to see if there are exceptions? Or will we apply those in follow ups (if they exist)?
