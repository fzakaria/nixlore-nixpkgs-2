From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/spacecookie: convert into settings-style service module
Date: Mon, 28 Dec 2020 05:19:13 +0000
Message-ID: <107766.rc549218754@nixpkgs.nixlore.dev>
In-Reply-To: <107766.patch.01e106aa0178@nixpkgs.nixlore.dev>
References: <107766@nixpkgs.nixlore.dev> <107766.patch.01e106aa0178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107766#discussion_r549218754
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/spacecookie.nix b/nixos/modules/services/networking/spacecookie.nix
> @@ -18,19 +23,58 @@ in {
> [...]
>          default = "/srv/gopher";
> -        description = "The root directory spacecookie serves via gopher.";
> +        description = ''
> +          The root directory spacecookie serves via gopher.
> +        '';
> +      };
> +
> +      package = mkOption {

Or you can use overlays. Either way works.
