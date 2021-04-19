From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Mon, 19 Apr 2021 03:11:14 +0000
Message-ID: <119719.rc615517637@nixpkgs.nixlore.dev>
In-Reply-To: <119719.patch.32e6d672bc70@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.patch.32e6d672bc70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r615517637
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/seafile-server/default.nix b/pkgs/servers/seafile-server/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    cp scripts/sql/sqlite/*.sql $out/share/seafile/sql
> +  '';
> +
> +  meta = with lib; {
> +    description =
> +      "File syncing and sharing software with file encryption and group sharing, emphasis on reliability and high performance";
> +    homepage = "https://github.com/haiwen/seafile-server";
> +    license = licenses.agpl3;

agpl3Only or agpl3Plus?
