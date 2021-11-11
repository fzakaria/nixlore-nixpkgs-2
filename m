From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hubstaff: 1.6.2-328c666b -> 1.6.3-b75e2da6
Date: Thu, 11 Nov 2021 13:22:07 +0000
Message-ID: <144206.rc747494251@nixpkgs.nixlore.dev>
In-Reply-To: <144206.patch.22f57bf7c45d@nixpkgs.nixlore.dev>
References: <144206@nixpkgs.nixlore.dev> <144206.patch.22f57bf7c45d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144206#discussion_r747494251
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hubstaff/default.nix b/pkgs/applications/misc/hubstaff/default.nix
> @@ -4,9 +4,9 @@
>  , curl, writeShellScript, common-updater-scripts }:
>  
>  let
> -  url = "https://hubstaff-production.s3.amazonaws.com/downloads/HubstaffClient/Builds/Release/1.6.2-328c666b/Hubstaff-1.6.2-328c666b.sh";
> -  version = "1.6.2-328c666b";
> -  sha256 = "0fmlblw19qk9s9xsl0dl705cnns825wrlc7navii4bvbsn6ycl5v";
> +  url = "https://hubstaff-production.s3.amazonaws.com/downloads/HubstaffClient/Builds/Release/1.6.3-b75e2da6/Hubstaff-1.6.3-b75e2da6.sh";

version should be substituted here.
