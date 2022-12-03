From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-static-sites-client: init at 1.0.021731
Date: Sat, 03 Dec 2022 10:59:46 +0000
Message-ID: <204145.rc1038763386@nixpkgs.nixlore.dev>
In-Reply-To: <204145.patch.8909db923f2b@nixpkgs.nixlore.dev>
References: <204145@nixpkgs.nixlore.dev> <204145.patch.8909db923f2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204145#discussion_r1038763386
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/azure-static-sites-client/default.nix b/pkgs/development/tools/azure-static-sites-client/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +  meta = with lib; {
> +    description = "Azure static sites client";
> +    homepage = "https://github.com/Azure/static-web-apps-cli";
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    license = licenses.unfree;
> +    maintainers = with maintainers; [ veehaitch ];
> +    platforms = [ "x86_64-linux" ];
> +  };

```suggestion
    mainProgram = "StaticSitesClient";
  };
```
