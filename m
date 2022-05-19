From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.deal: init at 4.23.3
Date: Thu, 19 May 2022 17:01:02 +0000
Message-ID: <173141.rc877306144@nixpkgs.nixlore.dev>
In-Reply-To: <173141.rc874010054@nixpkgs.nixlore.dev>
References: <173141@nixpkgs.nixlore.dev> <173141.rc874010054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173141#discussion_r877306144
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vaa/default.nix b/pkgs/development/python-modules/vaa/default.nix
> @@ -0,0 +1,55 @@
> +{ lib
> +, buildPythonPackage
> +, fetchFromGitHub
> +
> +  #build

I'd be more happy if we didn't have such comments in the first place. We can clearly see in code how these things are used and if they ever move places I'd imagine that they are not updated in the comments. Wrong comments are worse than no comments.
