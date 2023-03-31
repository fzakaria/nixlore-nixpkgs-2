From: "COLAMAroro" <COLAMAroro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulsar: init at 1.103.0
Date: Fri, 31 Mar 2023 12:37:26 +0000
Message-ID: <221862.rc1154424519@nixpkgs.nixlore.dev>
In-Reply-To: <221862.rc1153525964@nixpkgs.nixlore.dev>
References: <221862@nixpkgs.nixlore.dev> <221862.rc1153525964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221862#discussion_r1154424519
X-GitHub-Login: COLAMAroro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/pulsar/default.nix b/pkgs/applications/editors/pulsar/default.nix
> @@ -0,0 +1,169 @@
> [...]
> +let
> +  pname = "Pulsar";
> +  version = "1.103.0";
> +
> +  sourcesPath = {
> +    x86_64-linux = {
> +      tarname = "Linux.${pname}-${version}.tar.gz";
> +      hash = "sha256-O+mekV2h3mxRPYpIrpoPHQyRDuXgl+En8n8u2yBG8TQ=";

Went ahead and rewrote the update script in JavaScript (the main language of the upstream project), and this rewrite supports both hashes :)
