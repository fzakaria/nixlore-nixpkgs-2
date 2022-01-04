From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obb: init at 0.0.1
Date: Tue, 04 Jan 2022 22:35:08 +0000
Message-ID: <153496.rc778432665@nixpkgs.nixlore.dev>
In-Reply-To: <153496.rc778428408@nixpkgs.nixlore.dev>
References: <153496@nixpkgs.nixlore.dev> <153496.rc778428408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153496#discussion_r778432665
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/clojure/obb.nix b/pkgs/development/interpreters/clojure/obb.nix
> @@ -0,0 +1,82 @@
> [...]
> +  '';
> +
> +  passthru.tests = {
> +    simple = runCommand "${pname}-test" {} ''
> +      [ $(${obb}/bin/obb -e '(+ 1 2)') = '3' ]
> +      touch $out
> +    '';
> +  };

Makes sense, thanks!
