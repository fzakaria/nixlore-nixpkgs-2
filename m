From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.paf: init at 0.8.0; ocamlPackages.letsencrypt: init at 0.2.4
Date: Mon, 26 Apr 2021 13:02:01 +0000
Message-ID: <120716.rc620273868@nixpkgs.nixlore.dev>
In-Reply-To: <120716.rc620237634@nixpkgs.nixlore.dev>
References: <120716@nixpkgs.nixlore.dev> <120716.rc620237634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120716#discussion_r620273868
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/paf/default.nix b/pkgs/development/ocaml-modules/paf/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +  useDune2 = true;
> +  minimumOCamlVersion = "4.08";
> +
> +  propagatedBuildInputs = [
> +    mirage-stack
> +    mirage-time
> +    httpaf
> +    h2

Thanks, fixed.
