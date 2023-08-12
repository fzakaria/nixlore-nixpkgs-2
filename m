From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schemacrawler: init at 16.20.4
Date: Sat, 12 Aug 2023 04:55:12 +0000
Message-ID: <247912.rc1292069628@nixpkgs.nixlore.dev>
In-Reply-To: <247912@nixpkgs.nixlore.dev>
References: <247912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247912#discussion_r1292069628
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/schemacrawler-bin/default.nix b/pkgs/development/tools/schemacrawler-bin/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  '';
> +
> +  preferLocalBuild = true;
> +
> +  meta = with lib; {
> +    description = "Database schema discovery and comprehension tool";
> +    homepage = "https://www.schemacrawler.com/";
> +    license = licenses.gpl3;

```suggestion
    license = with licenses; [ epl10 gpl3Only lgpl3Only ];
```
see https://github.com/schemacrawler/SchemaCrawler/blob/8c11b547c468f1b015010c363ca60066b677545b/schemacrawler-api/src/main/java/schemacrawler/Version.java#L13-L15
