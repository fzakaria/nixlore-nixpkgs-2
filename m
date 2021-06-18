From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neo4j-desktop: init at 1.4.5
Date: Fri, 18 Jun 2021 11:44:38 +0000
Message-ID: <127341.rc654364320@nixpkgs.nixlore.dev>
In-Reply-To: <127341.patch.fce54d0f499c@nixpkgs.nixlore.dev>
References: <127341@nixpkgs.nixlore.dev> <127341.patch.fce54d0f499c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127341#discussion_r654364320
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/neo4j-desktop/default.nix b/pkgs/applications/misc/neo4j-desktop/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    substituteInPlace $out/share/applications/${pname}.desktop \
> +      --replace 'Exec=AppRun' 'Exec=${pname}'
> +    cp -r ${appimageContents}/usr/share/icons $out/share
> +  '';
> +
> +  meta = with lib; {
> +    description = "A GUI front-end for Neo4j";
> +    homepage = "http://www.neo4j.org/";

```suggestion
    homepage = "https://neo4j.com/";
```
