From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aquosctl: init at unstable-2014-04-06
Date: Sun, 27 Feb 2022 21:25:14 +0000
Message-ID: <162086.rc815493933@nixpkgs.nixlore.dev>
In-Reply-To: <162086.rc815487925@nixpkgs.nixlore.dev>
References: <162086@nixpkgs.nixlore.dev> <162086.rc815487925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162086#discussion_r815493933
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/aquosctl/default.nix b/pkgs/tools/misc/aquosctl/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +}:
> +
> +let
> +  pname = "aquosctl";
> +in
> +stdenv.mkDerivation {
> +  inherit pname;
> +  version = "unstable-2014-04-06";

Its mainly for readability and is used throughout nixpkgs. I tried to find a source for where its stated that its prefered, but ... I couldnt.
