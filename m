From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dolibarr: init at 15.0.3, nixos/dolibarr: init
Date: Sun, 04 Sep 2022 03:17:33 +0000
Message-ID: <189635.rc962233654@nixpkgs.nixlore.dev>
In-Reply-To: <189635.patch.c2563fe47629@nixpkgs.nixlore.dev>
References: <189635@nixpkgs.nixlore.dev> <189635.patch.c2563fe47629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189635#discussion_r962233654
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/dolibarr/default.nix b/pkgs/servers/web-apps/dolibarr/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  '';
> +
> +  passthru.tests = { inherit (nixosTests) dolibarr; };
> +
> +  meta = with lib; {
> +    description = "A enterprise resource planning (ERP) and customer relationship manager (CRM) server";
> +    homepage = "https://dolibarr.org/";
> +    license = licenses.gpl3;

`gpl3Plus` or ...`gpl3Only`?
