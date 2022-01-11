From: "StephenWithPH" <StephenWithPH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GnuCash: refactor in support of enabling GSettings
Date: Tue, 11 Jan 2022 03:40:47 +0000
Message-ID: <152518.rc781736120@nixpkgs.nixlore.dev>
In-Reply-To: <152518.rc781141593@nixpkgs.nixlore.dev>
References: <152518@nixpkgs.nixlore.dev> <152518.rc781141593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152518#discussion_r781736120
X-GitHub-Login: StephenWithPH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/gnucash/default.nix b/pkgs/applications/office/gnucash/default.nix
> @@ -1,106 +1,210 @@
> [...]
> +  pname   = "gnucash";
>    version = "4.9";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/gnucash/${pname}-${version}.tar.bz2";
> -    sha256 = "sha256-mlUcMMG3EhmfwiJ6EJr7mE177xjhOBcLvHIlxsH6ty0=";
> +    sha256 = "0bdpzb0wc9bjph5iff7133ppnkcqzfd10yi2qagij4mpq4q1qmcs";
> +    url    = "https://github.com/Gnucash/gnucash/releases/download/${version}/gnucash-${version}.tar.bz2";

fixed in 072900f31f1598aca35feb66e4c553bbe69a9509
