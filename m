From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photoprism: init at 2020-09-21
Date: Fri, 27 Nov 2020 16:10:58 +0000
Message-ID: <99016.rc531681435@nixpkgs.nixlore.dev>
In-Reply-To: <99016.rc496077624@nixpkgs.nixlore.dev>
References: <99016@nixpkgs.nixlore.dev> <99016.rc496077624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99016#discussion_r531681435
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/photoprism/default.nix b/pkgs/servers/web-apps/photoprism/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +  };
> +
> +in
> +stdenv.mkDerivation {
> +
> +  inherit pname version;
> +
> +  buildInputs = [

@danielfullmer @andir @SuperSandro2000 any opinions?
