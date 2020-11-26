From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add python diagrams from GitHub
Date: Thu, 26 Nov 2020 19:24:29 +0000
Message-ID: <102060.rc531198501@nixpkgs.nixlore.dev>
In-Reply-To: <102060.patch.e2d7984d8cae@nixpkgs.nixlore.dev>
References: <102060@nixpkgs.nixlore.dev> <102060.patch.e2d7984d8cae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102060#discussion_r531198501
X-GitHub-Login: andir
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

Is that a question or a statement (both here, below this line and in the other file)?

If there aren't any dependencies why aren't you removing the commented out line with the vendorSha256?
