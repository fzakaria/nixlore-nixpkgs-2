From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simplescreenrecorder: 0.3.11 -> 0.4.2
Date: Mon, 23 Nov 2020 21:43:59 +0000
Message-ID: <102362.rc529015493@nixpkgs.nixlore.dev>
In-Reply-To: <102362.patch.3c35b4b1ed00@nixpkgs.nixlore.dev>
References: <102362@nixpkgs.nixlore.dev> <102362.patch.3c35b4b1ed00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102362#discussion_r529015493
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/simplescreenrecorder/default.nix b/pkgs/applications/video/simplescreenrecorder/default.nix
> @@ -1,14 +1,14 @@
> [...]
>    pname = "simplescreenrecorder";
> -  version = "0.3.11";
> +  version = "0.4.2";
>  
>    src = fetchurl {
>      url = "https://github.com/MaartenBaert/ssr/archive/${version}.tar.gz";
> -    sha256 = "0l6irdadqpajvv0dj3ngs1231n559l0y1pykhs2h7526qm4w7xal";
> +    sha256 = "04953d45kgg86a7146iscmlwrkc9w9aiqgz4jgm05x63qxwlknm6";

I would prefer if we use fetchFromGitHub here.
