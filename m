From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angsd: init at 0.937
Date: Tue, 01 Mar 2022 08:23:58 +0000
Message-ID: <162238.rc816542557@nixpkgs.nixlore.dev>
In-Reply-To: <162238.rc816286297@nixpkgs.nixlore.dev>
References: <162238@nixpkgs.nixlore.dev> <162238.rc816286297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162238#discussion_r816542557
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/angsd/default.nix b/pkgs/applications/science/biology/angsd/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  pname = "angsd";
> +  version = "0.937";
> +
> +  src = fetchFromGitHub {
> +    owner = "ANGSD";
> +    repo = "angsd";
> +    sha256 = "1020gh066dprqhfi90ywqzqqnq7awn49wrkkjnizmmab52v00kxs";
> +    rev = "refs/tags/${version}";

You're right! :-)
