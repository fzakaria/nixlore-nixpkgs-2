From: "snicket2100" <snicket2100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbfeeder: init at 1.0.8
Date: Wed, 20 Jul 2022 07:02:22 +0000
Message-ID: <180697.rc925245733@nixpkgs.nixlore.dev>
In-Reply-To: <180697.rc922613832@nixpkgs.nixlore.dev>
References: <180697@nixpkgs.nixlore.dev> <180697.rc922613832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180697#discussion_r925245733
X-GitHub-Login: snicket2100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/rbfeeder/default.nix b/pkgs/applications/radio/rbfeeder/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  pname = "rbfeeder";
> +  version = "1.0.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "airnavsystems";
> +    repo = pname;
> +    rev = "17a5f65da1b9ca1a01c636eb728ea6db9010b708";
> +    sha256 = "sha256:16s1ybz2r0fn92rdpwhlkcys0sgwjsfbqmkdccp7n2k7vzsi5y4j";

Thanks. fixing.
