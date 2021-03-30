From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ombi: init at 4.0.1292
Date: Tue, 30 Mar 2021 08:33:13 +0000
Message-ID: <117946.rc603892977@nixpkgs.nixlore.dev>
In-Reply-To: <117946.patch.07e70c2769f3@nixpkgs.nixlore.dev>
References: <117946@nixpkgs.nixlore.dev> <117946.patch.07e70c2769f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117946#discussion_r603892977
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ombi/default.nix b/pkgs/servers/ombi/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  passthru = {
> +    updateScript = ./update.sh;
> +    tests.smoke-test = nixosTests.ombi;
> +  };
> +
> +  meta = with lib; {
> +    description = "Ombi is a self-hosted web application that automatically gives your shared Plex or Emby users the ability to request content by themselves.";

```suggestion
    description = "Self-hosted web application that automatically gives your shared Plex or Emby users the ability to request content by themselves";
```
