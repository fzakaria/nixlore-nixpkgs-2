From: "addict3d" <addict3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add python diagrams from GitHub
Date: Sat, 10 Apr 2021 11:25:43 +0000
Message-ID: <102060.rc611033011@nixpkgs.nixlore.dev>
In-Reply-To: <102060.rc531198501@nixpkgs.nixlore.dev>
References: <102060@nixpkgs.nixlore.dev> <102060.rc531198501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102060#discussion_r611033011
X-GitHub-Login: addict3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/round/default.nix b/pkgs/applications/graphics/round/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "mingrammer";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "09brjr3h4qnhlidxlki1by5anahxy16ai078zm4k7ryl579amzdw";
> +  };
> +
> +  #vendorSha256 = "17v5nzswaaaabawxrvkza8a5d9aqyhb2gkncp3fqv6rszmkwwww6";  # there isn't any?

It was a statement. Sorry, I PR'ed this is a messy state. Cleaning
