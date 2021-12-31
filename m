From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcp: init at 0.4.0
Date: Fri, 31 Dec 2021 05:52:41 +0000
Message-ID: <152869.rc776931701@nixpkgs.nixlore.dev>
In-Reply-To: <152869.rc776930811@nixpkgs.nixlore.dev>
References: <152869@nixpkgs.nixlore.dev> <152869.rc776930811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152869#discussion_r776931701
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pcp/default.nix b/pkgs/tools/misc/pcp/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "dennis-tra";
> +    repo = "pcp";
> +    rev = "v${version}";
> +    sha256 = "sha256-aZO8VuOiYhOPctFKZ6a2psJB0lKHlPc+NLy2RWDU4JI=";
> +  };
> +
> +  vendorSha256 = "sha256-fXDOOxkl4Rws28uUmOO4MxljrJPIXgWo9YYkKazr18A=";

My bad, I thought you were telling me to get rid of the argument on first glance.
