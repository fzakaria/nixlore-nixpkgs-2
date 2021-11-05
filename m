From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nzyme: init at 1.1.1
Date: Fri, 05 Nov 2021 13:57:30 +0000
Message-ID: <141480.rc743683934@nixpkgs.nixlore.dev>
In-Reply-To: <141480.rc731846826@nixpkgs.nixlore.dev>
References: <141480@nixpkgs.nixlore.dev> <141480.rc731846826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141480#discussion_r743683934
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/nzyme/default.nix b/pkgs/servers/web-apps/nzyme/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +stdenv.mkDerivation rec {
> +    pname = "nzyme";
> +    version = "1.1.1";
> +
> +    builder = ./builder.sh;
> +
> +    src = fetchurl {
> +        url = "https://assets.nzyme.org/releases/${pname}-${version}.jar";

Either works fine but I am not a big fan of substituting pname because it makes it harder to read.
