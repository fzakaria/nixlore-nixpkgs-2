From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Mon, 11 Oct 2021 12:59:32 +0000
Message-ID: <119110.rc726095518@nixpkgs.nixlore.dev>
In-Reply-To: <119110@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#discussion_r726095518
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/peertube/build-tools.nix b/pkgs/servers/peertube/build-tools.nix
> @@ -0,0 +1,32 @@
> [...]
> +    inherit version;
> +    pname = "peertube-tools";
> +    src = sources;
> +
> +    nativeBuildInputs = [ nodejs yarn ];
> +
> +    buildPhase = ''
> +      patchShebangs scripts

patching is normally done in postPatch.
