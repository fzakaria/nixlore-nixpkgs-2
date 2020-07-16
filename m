From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nfs-ganesha: init at 3.3
Date: Thu, 16 Jul 2020 11:02:07 +0000
Message-ID: <92813.rc455704184@nixpkgs.nixlore.dev>
In-Reply-To: <92813.rc453077404@nixpkgs.nixlore.dev>
References: <92813@nixpkgs.nixlore.dev> <92813.rc453077404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92813#discussion_r455704184
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nfs-ganesha/default.nix b/pkgs/servers/nfs-ganesha/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "nfs-ganesha";
> +    repo = "nfs-ganesha";
> +    rev = "V${version}";
> +    sha256 = "1w48rqrbqah0hnirvjdz8lyr9ah8b73j3cgsppb04gnrmpssgmb6";
> +  };
> +
> +  patches = [ ./sysstatedir.patch ];

@jtojnar For now I do not see a possibility to get rid of the patch. Should we move forward with the PR?
