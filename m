From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ibus-engines.bamboo: 0.7.0 -> 0.7.7
Date: Sat, 09 Apr 2022 08:17:57 +0000
Message-ID: <167901.rc846599455@nixpkgs.nixlore.dev>
In-Reply-To: <167901.patch.5ec971314eff@nixpkgs.nixlore.dev>
References: <167901@nixpkgs.nixlore.dev> <167901.patch.5ec971314eff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167901#discussion_r846599455
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-bamboo/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-bamboo/default.nix
> @@ -11,16 +12,18 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "sha256-WKNDrm8PSU/F8MzpVsJ9oUkbolCxrwbjOZYYNiFr5Qs=";
> +    sha256 = "1qdkimq4n9bxqjlnd00dggvx09cf4wqwk0kpgj01jd0i6ahggns1";
>    };
>  
>    nativeBuildInputs = [
> +    glib
> +    gtk3

Maybe move these to buildInputs?
