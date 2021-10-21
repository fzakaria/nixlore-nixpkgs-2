From: "Jakobu5" <Jakobu5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nzyme: init at 1.1.1
Date: Thu, 21 Oct 2021 13:43:30 +0000
Message-ID: <141480.rc733692545@nixpkgs.nixlore.dev>
In-Reply-To: <141480.rc731846981@nixpkgs.nixlore.dev>
References: <141480@nixpkgs.nixlore.dev> <141480.rc731846981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141480#discussion_r733692545
X-GitHub-Login: Jakobu5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/nzyme/default.nix b/pkgs/servers/web-apps/nzyme/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    src = fetchurl {
> +        url = "https://assets.nzyme.org/releases/${pname}-${version}.jar";
> +        sha256 = "1ygbblgqqwad389g2szabdacc218b4bvm240fk4l73x7w8halr9b";
> +    };
> +
> +    buildInputs = [ ];
> +    dontUnpack = true;
> +    inherit jre;

It's needed for the nix-store path in `$out/bin/nzyme`.
