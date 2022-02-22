From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] unigine-heaven: init at 4.0
Date: Tue, 22 Feb 2022 23:58:40 +0000
Message-ID: <161221.rc812459640@nixpkgs.nixlore.dev>
In-Reply-To: <161221.r890493938@nixpkgs.nixlore.dev>
References: <161221@nixpkgs.nixlore.dev> <161221.r890493938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161221#discussion_r812459640
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/unigine_heaven/default.nix b/pkgs/applications/graphics/unigine_heaven/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +}:
> +
> +let
> +  version = "4.0";
> +in
> +
> +stdenv.mkDerivation {
> +  name = "Unigine_Heaven";

 The `name` attribute should not be specified here at all, since nix generates that automatically from pname and version. See also: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md
