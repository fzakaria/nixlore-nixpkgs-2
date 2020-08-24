From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pylode: init at 2.8.6
Date: Mon, 24 Aug 2020 12:04:42 +0000
Message-ID: <95863.rc475550774@nixpkgs.nixlore.dev>
In-Reply-To: <95863.patch.975ec901f649@nixpkgs.nixlore.dev>
References: <95863@nixpkgs.nixlore.dev> <95863.patch.975ec901f649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95863#discussion_r475550774
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/pylode/default.nix b/pkgs/misc/pylode/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  # Import errors in pylode tests
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/RDFLib/pyLODE";
> +    description = "An OWL ontology documentation tool using Python and templating, based on LODE";
> +    license = licenses.gpl3;

Use of this is deprecated per https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206

It looks like ``gpl3Only`` vs ``gpl3Plus`` is appropriate here based on the license text.
