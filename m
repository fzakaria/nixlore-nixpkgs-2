From: "tomcur" <tomcur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwig-studio5: init at 5.0
Date: Thu, 29 Jun 2023 14:54:53 +0000
Message-ID: <240537.rc1246737912@nixpkgs.nixlore.dev>
In-Reply-To: <240537.patch.3b9ec6d418e5@nixpkgs.nixlore.dev>
References: <240537@nixpkgs.nixlore.dev> <240537.patch.3b9ec6d418e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240537#discussion_r1246737912
X-GitHub-Login: tomcur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29944,7 +29944,11 @@ with pkgs;
>      libjpeg = libjpeg.override { enableJpeg8 = true; };
>    };

Remove this newline to keep the listing of Bitwig versions consistent.
