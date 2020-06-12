From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] html5validator: init at 0.3.3
Date: Fri, 12 Jun 2020 19:29:37 +0000
Message-ID: <90190.rc439605575@nixpkgs.nixlore.dev>
In-Reply-To: <90190.patch.39b081fcd73a@nixpkgs.nixlore.dev>
References: <90190@nixpkgs.nixlore.dev> <90190.patch.39b081fcd73a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90190#discussion_r439605575
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/html5validator/default.nix b/pkgs/applications/misc/html5validator/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  propagatedBuildInputs = [ openjdk ];
> +
> +  checkInputs = [ nose ];
> +  checkPhase = "PATH=$PATH:$out/bin nosetests";
> +
> +  meta = with stdenv.lib; {
> +    description = "Command line tool that tests files for HTML5 validity";

please add homepage, this can just point to the github repo
