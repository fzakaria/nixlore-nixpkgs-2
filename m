From: "mucaho" <mucaho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protege: init at 5.5.0
Date: Sun, 20 Jun 2021 22:07:05 +0000
Message-ID: <97365.rc654995057@nixpkgs.nixlore.dev>
In-Reply-To: <97365.rc654744655@nixpkgs.nixlore.dev>
References: <97365@nixpkgs.nixlore.dev> <97365.rc654744655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97365#discussion_r654995057
X-GitHub-Login: mucaho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/protege/default.nix b/pkgs/applications/science/logic/protege/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    icoFileToHiColorTheme $out/src/app/Protege.ico $pname $out
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Ontology editor and framework for building intelligent systems";
> +    license = lib.licenses.bsd2;

The official github protege distribution license is BSD-2 https://github.com/protegeproject/protege-distribution .
Putting other licenses in the meta field makes it sound like the user may choose which license terms they accept, which is not the case here.
