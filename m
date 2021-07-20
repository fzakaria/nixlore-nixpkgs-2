From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ode: 0.12 -> 0.16.2
Date: Tue, 20 Jul 2021 10:37:15 +0000
Message-ID: <130644.rc673006888@nixpkgs.nixlore.dev>
In-Reply-To: <130644.patch.0ea333554146@nixpkgs.nixlore.dev>
References: <130644@nixpkgs.nixlore.dev> <130644.patch.0ea333554146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130644#discussion_r673006888
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ode/default.nix b/pkgs/development/libraries/ode/default.nix
> @@ -2,16 +2,16 @@
> [...]
> +    url = "https://bitbucket.org/odedevs/${pname}/downloads/${pname}-${version}.tar.gz";
> +    sha256 = "08hgh4gqdk77jcw8b7gq2mwsfg4a5v5y0j7g42bxiqhmn3ffnsmj";
>    };
>  
>    meta = with lib; {
>      description = "Open Dynamics Engine";
> -    homepage = "https://sourceforge.net/projects/opende";
> +    homepage = "https://www.ode.org";

I confirm that the SF project page links to the new website.
