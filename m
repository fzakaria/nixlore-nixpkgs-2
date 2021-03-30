From: "andreisergiu98" <andreisergiu98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ombi: init at 4.0.1292
Date: Tue, 30 Mar 2021 09:16:32 +0000
Message-ID: <117946.rc603925182@nixpkgs.nixlore.dev>
In-Reply-To: <117946.rc603892814@nixpkgs.nixlore.dev>
References: <117946@nixpkgs.nixlore.dev> <117946.rc603892814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117946#discussion_r603925182
X-GitHub-Login: andreisergiu98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ombi/default.nix b/pkgs/servers/ombi/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    updateScript = ./update.sh;
> +    tests.smoke-test = nixosTests.ombi;
> +  };
> +
> +  meta = with lib; {
> +    description = "Ombi is a self-hosted web application that automatically gives your shared Plex or Emby users the ability to request content by themselves.";
> +    homepage = "https://ombi.io/";
> +    license = licenses.gpl2;

In the license it states `GNU GENERAL PUBLIC LICENSE Version 2, June 1991`. I will change it to gpl2Only.
