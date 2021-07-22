From: "balodja" <balodja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OpenModelica 1.17.0 package
Date: Thu, 22 Jul 2021 19:10:04 +0000
Message-ID: <122828.rc675092909@nixpkgs.nixlore.dev>
In-Reply-To: <122828.rc674661573@nixpkgs.nixlore.dev>
References: <122828@nixpkgs.nixlore.dev> <122828.rc674661573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122828#discussion_r675092909
X-GitHub-Login: balodja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/openmodelica/omlibrary/fakegit.nix b/pkgs/applications/science/misc/openmodelica/omlibrary/fakegit.nix
> @@ -0,0 +1,53 @@
> [...]
> +    (rpl r.url) + "-" + (rpl r.rev);
> +
> +in
> +stdenv.mkDerivation {
> +  name = "fakegit";
> +
> +  buildCommand = ''
> +        mkdir -pv $out/repos

OK, done in f1292a953e5
