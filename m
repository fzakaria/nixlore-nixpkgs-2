From: "jakuzure" <jakuzure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roam-research: add aarch64-darwin and x86_64-darwin support
Date: Sat, 30 Sep 2023 17:50:39 +0000
Message-ID: <258236.rc1341991984@nixpkgs.nixlore.dev>
In-Reply-To: <258236.rc1341991579@nixpkgs.nixlore.dev>
References: <258236@nixpkgs.nixlore.dev> <258236.rc1341991579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258236#discussion_r1341991984
X-GitHub-Login: jakuzure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/roam-research/linux.nix b/pkgs/applications/office/roam-research/linux.nix
> @@ -0,0 +1,81 @@
> [...]
> +  pname = "roam-research";
> +  version = "0.0.18";
> +
> +  src = fetchurl {
> +    url =
> +      "https://roam-electron-deploy.s3.us-east-2.amazonaws.com/${pname}_${version}_amd64.deb";
> +    sha256 = "sha256-veDWBFZbODsdaO1UdfuC4w6oGCkeVBe+fqKn5XVHKDQ=";
> +  };

Oops, nice catch, will fix it shortly, thanks!
