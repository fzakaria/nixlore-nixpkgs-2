From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add couple python dependencies
Date: Thu, 15 Apr 2021 21:28:50 +0000
Message-ID: <119573.rc614403190@nixpkgs.nixlore.dev>
In-Reply-To: <119573.patch.f4c9dc066f8b@nixpkgs.nixlore.dev>
References: <119573@nixpkgs.nixlore.dev> <119573.patch.f4c9dc066f8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119573#discussion_r614403190
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sparklines/default.nix b/pkgs/development/python-modules/sparklines/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  checkPhase = ''
> +    py.test test
> +  '';
> +
> +  meta = with lib; {
> +    description = "This Python package implements Edward Tufte's concept of sparklines, but limited to text only";
> +    homepage = "https://github.com/deeplook/sparklines";
> +    license = licenses.gpl3Only;

maintainer missing.
