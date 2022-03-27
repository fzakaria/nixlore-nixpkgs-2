From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sslmate-agent: init at 1.99.11
Date: Sun, 27 Mar 2022 14:17:43 +0000
Message-ID: <165788.rc835914366@nixpkgs.nixlore.dev>
In-Reply-To: <165788.patch.e994ca8597bf@nixpkgs.nixlore.dev>
References: <165788@nixpkgs.nixlore.dev> <165788.patch.e994ca8597bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165788#discussion_r835914366
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sslmate-agent/default.nix b/pkgs/development/tools/sslmate-agent/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  nativeBuildInputs = [
> +    dpkg
> +    autoPatchelfHook
> +  ];
> +
> +  dontBuild = true;
> +  dontConfigure = true;
> +

Does this break anything? Otherwise please keep them enabled.
