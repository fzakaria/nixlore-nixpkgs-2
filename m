From: "penguwin" <penguwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] melt: init at 0.2.0
Date: Fri, 18 Mar 2022 17:42:54 +0000
Message-ID: <164439.rc830222489@nixpkgs.nixlore.dev>
In-Reply-To: <164439.rc829818109@nixpkgs.nixlore.dev>
References: <164439@nixpkgs.nixlore.dev> <164439.rc829818109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164439#discussion_r830222489
X-GitHub-Login: penguwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/melt/default.nix b/pkgs/tools/security/melt/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    repo = "melt";
> +    rev = "v${version}";
> +    sha256 = "sha256-HambmUodAwgi1/r/Nj7P7gXNK5pyBO3omMZ9ZvSK7cc=4";
> +  };
> +
> +  vendorSha256 = "sha256-1f3QBbWaTiplEp/4ihds1PwrEnoq/81TzlT46TufGFs=";
> +
> +  doCheck = false;

Good catch 👍! Took this over from a template, there's no reason not to run the tests here
