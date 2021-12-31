From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.datafusion: init at 0.4.0
Date: Fri, 31 Dec 2021 14:36:12 +0000
Message-ID: <152763.rc777015639@nixpkgs.nixlore.dev>
In-Reply-To: <152763.rc776904755@nixpkgs.nixlore.dev>
References: <152763@nixpkgs.nixlore.dev> <152763.rc776904755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152763#discussion_r777015639
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -199,6 +199,7 @@ stdenv.mkDerivation rec {
>          "S3RegionResolutionTest.PublicBucket"
>          "S3RegionResolutionTest.RestrictedBucket"
>          "TestMinioServer.Connect"
> +        "TestS3FS.DeleteDir"

I wonder if they should've been passing at all, since these tests access the network IIRC.
