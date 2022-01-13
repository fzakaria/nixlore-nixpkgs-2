From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] more terraform cleanup
Date: Thu, 13 Jan 2022 21:56:28 +0000
Message-ID: <154936.rc784353483@nixpkgs.nixlore.dev>
In-Reply-To: <154936.patch.090872ef68bc@nixpkgs.nixlore.dev>
References: <154936@nixpkgs.nixlore.dev> <154936.patch.090872ef68bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154936#discussion_r784353483
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -33589,7 +33589,6 @@ with pkgs;
>      buildGoModule = buildGo117Module;
>    })
>      mkTerraform
> -    terraform_0_12

Does this need a throw in `aliases.nix`?
