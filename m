From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] postgresql: Remove dev dependencies from closure
Date: Thu, 18 Aug 2022 22:43:27 +0000
Message-ID: <179962.rc949659385@nixpkgs.nixlore.dev>
In-Reply-To: <179962.rc920012661@nixpkgs.nixlore.dev>
References: <179962@nixpkgs.nixlore.dev> <179962.rc920012661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179962#discussion_r949659385
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/sgml+xml/schemas/sgml-dtd/docbook/4.2.nix b/pkgs/data/sgml+xml/schemas/sgml-dtd/docbook/4.2.nix
> @@ -0,0 +1,42 @@
> [...]
> +    url = "http://www.oasis-open.org/cover/ISOEnts.zip";
> +    sha256 = "1clrkaqnvc1ja4lj8blr0rdlphngkcda3snm7b9jzvcn76d3br6w";
> +  };
> +
> +in
> +
> +stdenv.mkDerivation {
> +  name = "docbook-sgml-4.2";

Refractored into a separate file
