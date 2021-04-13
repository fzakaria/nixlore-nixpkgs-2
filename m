From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] materialize: init at 0.7.1
Date: Tue, 13 Apr 2021 00:05:10 +0000
Message-ID: <118685.rc612029721@nixpkgs.nixlore.dev>
In-Reply-To: <118685.rc611853229@nixpkgs.nixlore.dev>
References: <118685@nixpkgs.nixlore.dev> <118685.rc611853229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118685#discussion_r612029721
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/materialize/default.nix b/pkgs/servers/sql/materialize/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "MaterializeInc";
> +    repo = pname;
> +    inherit rev;
> +    sha256 = "01fhqjzzz9p0gpdbvkfz0p6422akyx5qfqgj3a78mgwiy83jfypj";
> +  };
> +
> +  cargoSha256 = "0gfpv3rqmr18lbja1hl1iipn20fnnxslcwr3l2yb2k06sp19pcz9";

I didn't mean to replace the hashes with sri ones. I got a hash mismatch and maybe suggested the wrong hash to be updated.
