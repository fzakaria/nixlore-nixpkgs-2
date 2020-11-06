From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pass-secret-service: init at unstable-2020-04-12
Date: Fri, 06 Nov 2020 11:13:11 +0000
Message-ID: <102764.rc518684868@nixpkgs.nixlore.dev>
In-Reply-To: <102764.rc518661581@nixpkgs.nixlore.dev>
References: <102764@nixpkgs.nixlore.dev> <102764.rc518661581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102764#discussion_r518684868
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pass-secret-service/default.nix b/pkgs/applications/misc/pass-secret-service/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    make test
> +    runHook postCheck
> +  '';
> +
> +  meta = {
> +    description = "Libsecret D-Bus API with pass as the backend";
> +    homepage = "https://github.com/mdellweg/pass_secret_service/";
> +    license = stdenv.lib.licenses.gpl3;

Thanks, fixed for both packages.
