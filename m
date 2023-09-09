From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazecor: init at 1.3.6
Date: Sat, 09 Sep 2023 17:12:43 +0000
Message-ID: <254264.rc1320611208@nixpkgs.nixlore.dev>
In-Reply-To: <254264.patch.4f2eaf6a5ffb@nixpkgs.nixlore.dev>
References: <254264@nixpkgs.nixlore.dev> <254264.patch.4f2eaf6a5ffb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254264#discussion_r1320611208
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bazecor/default.nix b/pkgs/applications/misc/bazecor/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Graphical configurator for Dygma Products";
> +    homepage = "https://github.com/Dygmalab/Bazecor";
> +    changelog = "https://github.com/Dygmalab/Bazecor/releases/tag/bazecor-${version}";
> +    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
> +    license = lib.licenses.gpl3;

```suggestion
    license = lib.licenses.gpl3Only;
```
