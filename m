From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OpenModelica 1.17.0 package
Date: Fri, 23 Jul 2021 16:12:01 +0000
Message-ID: <122828.rc675680633@nixpkgs.nixlore.dev>
In-Reply-To: <122828.patch.5c8561f11aac@nixpkgs.nixlore.dev>
References: <122828@nixpkgs.nixlore.dev> <122828.patch.5c8561f11aac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122828#discussion_r675680633
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/openmodelica/omsimulator/default.nix b/pkgs/applications/science/misc/openmodelica/omsimulator/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  omdir = "OMSimulator";
> +  omdeps = [ openmodelica.omcompiler ];
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ readline libxml2 boost ];
> +
> +  meta = with lib; {

lib is not in scope
