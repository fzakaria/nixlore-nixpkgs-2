From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimageTools.wrapAppImage: default produced derivations to `sourceProvenance` `binaryNativeCode`
Date: Tue, 14 Jun 2022 21:19:17 +0000
Message-ID: <177308.rc897331708@nixpkgs.nixlore.dev>
In-Reply-To: <177308.rc897265071@nixpkgs.nixlore.dev>
References: <177308@nixpkgs.nixlore.dev> <177308.rc897265071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177308#discussion_r897331708
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
> @@ -37,14 +37,24 @@ rec {
>    extractType2 = extract;

I'm really hoping this is all just a first pass and maintainers will continually refine things. But I've left in the possibility of override so they can.
