From: "jslight90" <jslight90@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] GitLab 13.0.14 -> 13.6.0
Date: Mon, 05 Oct 2020 23:58:16 +0000
Message-ID: <99116.rc499934288@nixpkgs.nixlore.dev>
In-Reply-To: <99116.rc499412706@nixpkgs.nixlore.dev>
References: <99116@nixpkgs.nixlore.dev> <99116.rc499412706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99116#discussion_r499934288
X-GitHub-Login: jslight90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitlab/default.nix b/pkgs/applications/version-management/gitlab/default.nix
> @@ -28,6 +28,10 @@ let
>            patches = [ ./fix-grpc-ar.patch ];
>            dontBuild = false;
>          };
> +        # the openssl needs the openssl include files

I don't see why; it's a required dependency for building the packages, as is everything else in the first commit.  The second commit adds the necessary changes to the NixOS module.
