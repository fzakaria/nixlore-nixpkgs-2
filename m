From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geoserver: init at 2.21.0
Date: Tue, 21 Jun 2022 04:15:03 +0000
Message-ID: <178376.rc902146043@nixpkgs.nixlore.dev>
In-Reply-To: <178376.patch.c976deee0a00@nixpkgs.nixlore.dev>
References: <178376@nixpkgs.nixlore.dev> <178376.patch.c976deee0a00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178376#discussion_r902146043
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22930,6 +22908,32 @@ with pkgs;
>  
>    zipkin = callPackage ../servers/monitoring/zipkin { };
>  
> +  ### SERVERS / GEOSPATIAL

Please move the reformatting into a different commit
