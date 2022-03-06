From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloat: init at unstable-2022-03-31
Date: Sun, 06 Mar 2022 19:22:04 +0000
Message-ID: <162082.rc820275792@nixpkgs.nixlore.dev>
In-Reply-To: <162082.rc820149325@nixpkgs.nixlore.dev>
References: <162082@nixpkgs.nixlore.dev> <162082.rc820149325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162082#discussion_r820275792
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21027,6 +21027,8 @@ with pkgs;
>  
>    bird = callPackage ../servers/bird { };
>  
> +  bloat = callPackage ../servers/bloat { };

> The client may use a web server but it's still a client and not serving other users, right?

It's made to serve multiple users. eg, https://bloat.freesoftwareextremist.com/ is meant to be used by any user of freesoftwareextremist.com (or any other mastodon / pleroma instance for that matter)
