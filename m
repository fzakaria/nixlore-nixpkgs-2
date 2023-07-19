From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydrogen-web: init at 0.4.0
Date: Wed, 19 Jul 2023 18:49:22 +0000
Message-ID: <244352.rc1268531600@nixpkgs.nixlore.dev>
In-Reply-To: <244352.patch.94ea0081e135@nixpkgs.nixlore.dev>
References: <244352@nixpkgs.nixlore.dev> <244352.patch.94ea0081e135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244352#discussion_r1268531600
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/hydrogen-web/unwrapped.nix b/pkgs/applications/networking/instant-messengers/hydrogen-web/unwrapped.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +    cp -R target $out
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Lightweight matrix client with legacy and mobile browser support";

homepage is missing
