From: "bbenne10" <bbenne10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/direnv: init
Date: Wed, 12 Oct 2022 15:40:03 +0000
Message-ID: <192667.c1276383183@nixpkgs.nixlore.dev>
In-Reply-To: <192667@nixpkgs.nixlore.dev>
References: <192667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192667#issuecomment-1276383183
X-GitHub-Login: bbenne10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No this PR doesn't add another, it will allow you to replace [the existing instructions for NixOS](https://github.com/nix-community/nix-direnv#via-configurationnix-in-nixos) with much simpler ones, namely
> 
> ```nix
> {
>   programs.direnv.enable = true;
> }
> ```

I will have to describe the old behavior and the new behavior until acceptance of the new version is high enough. Likely well beyond the 22.11 release, as old installs may not be updated immediately.

Do know that I have said I support this change once appropriate changes are made to direnv as to allow the user to provide augmentations to the direnv stdlib. I am holding off approval until direnv/direnv#990 is approved, merged, released and updated in nixpkgs.
