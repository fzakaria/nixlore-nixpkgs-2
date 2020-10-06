From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gerbera: init at 1.6.1
Date: Tue, 06 Oct 2020 16:31:23 +0000
Message-ID: <93226.rc500437047@nixpkgs.nixlore.dev>
In-Reply-To: <93226.rc500109557@nixpkgs.nixlore.dev>
References: <93226@nixpkgs.nixlore.dev> <93226.rc500109557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93226#discussion_r500437047
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gerbera/default.nix b/pkgs/servers/gerbera/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  optionOnOff = option: if option then "on" else "off";
> +in stdenv.mkDerivation rec {
> +  pname = "gerbera";
> +  version = "1.5.0";
> +
> +  src = fetchgit {
> +    url = meta.repositories.git;
> +    rev = "0c486fc53b097227db2443c738647690635bdf99";

That's a good question...
I don't recall my reasoning there, i'll adapt.
