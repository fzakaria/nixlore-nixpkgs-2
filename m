From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add --rev to update-source-version, add a generic unstable updater
Date: Tue, 20 Oct 2020 08:26:35 +0000
Message-ID: <101083.rc508306830@nixpkgs.nixlore.dev>
In-Reply-To: <101083.rc508064398@nixpkgs.nixlore.dev>
References: <101083@nixpkgs.nixlore.dev> <101083.rc508064398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101083#discussion_r508306830
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/unstable-updater.nix b/pkgs/common-updater/unstable-updater.nix
> @@ -0,0 +1,34 @@
> [...]
> +# commit.
> +{ attrPath
> +, url # The git url, usually just src.url
> +}:
> +
> +let
> +  updateScript = writeScript "unstable-update-script.sh" ''
> +    #! ${stdenv.shell}

Done
