From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skytemple: 1.3.2 -> 1.3.10
Date: Sat, 12 Mar 2022 22:48:14 +0000
Message-ID: <162931.rc825360529@nixpkgs.nixlore.dev>
In-Reply-To: <162931.patch.009eb36cc8c8@nixpkgs.nixlore.dev>
References: <162931@nixpkgs.nixlore.dev> <162931.patch.009eb36cc8c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162931#discussion_r825360529
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gbulb/default.nix b/pkgs/development/python-modules/gbulb/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  propagatedBuildInputs = [
> +    pygobject3
> +  ];
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "GLib implementation of PEP 3156";

Missing homepage.
