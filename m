From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gobgpd: init at 2.26.0
Date: Wed, 07 Apr 2021 00:28:11 +0000
Message-ID: <111316.rc608261641@nixpkgs.nixlore.dev>
In-Reply-To: <111316.patch.9a2af3baf2a2@nixpkgs.nixlore.dev>
References: <111316@nixpkgs.nixlore.dev> <111316.patch.9a2af3baf2a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111316#discussion_r608261641
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/gobgpd/default.nix b/pkgs/servers/misc/gobgpd/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    -s -w -extldflags '-static'
> +  '';
> +
> +  subPackages = [ "cmd/gobgpd" ];
> +
> +  meta = with lib; {
> +    description = "BGP implemented in Go";
> +    homepage = "https://osrg.github.io/gobgp/";

```suggestion
    homepage = "https://osrg.github.io/gobgp/";
    changelog = "https://github.com/osrg/gobgp/releases/tag/v${version}";
```
