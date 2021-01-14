From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] profanity: 0.9.5 -> 0.10.0
Date: Thu, 14 Jan 2021 15:07:40 +0000
Message-ID: <109369.rc557464041@nixpkgs.nixlore.dev>
In-Reply-To: <109369.patch.63bb84bbe214@nixpkgs.nixlore.dev>
References: <109369@nixpkgs.nixlore.dev> <109369.patch.63bb84bbe214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109369#discussion_r557464041
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/profanity/default.nix b/pkgs/applications/networking/instant-messengers/profanity/default.nix
> @@ -22,20 +22,16 @@ with stdenv.lib;
> [...]
>      repo = "profanity";
>      rev = version;
> -    sha256 = "14vbblf639f90bb4npg2xv53cpvk9am9ic4pmc1vnv4m3zsndjg5";
> +    sha256 = "0a9rzhnivxcr8v02xxzrbck7pvvv4c66ap2zy0gzxhri5p8ac03r";
>    };
>  
>    patches = [
> -    (fetchpatch {

Please remove fetchpatch from inputs.
