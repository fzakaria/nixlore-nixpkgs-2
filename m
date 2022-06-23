From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trino-cli: init at 387
Date: Thu, 23 Jun 2022 16:55:28 +0000
Message-ID: <178753.rc905259833@nixpkgs.nixlore.dev>
In-Reply-To: <178753.patch.f66f16c103d7@nixpkgs.nixlore.dev>
References: <178753@nixpkgs.nixlore.dev> <178753.patch.f66f16c103d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178753#discussion_r905259833
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/trino-cli/default.nix b/pkgs/development/tools/database/trino-cli/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +        --add-flags "-jar $out/share/java/${jarfilename}"
> +
> +      runHook postInstall
> +    '';
> +
> +    meta = with lib; {
> +      description =
> +        "The Trino CLI provides a terminal-based, interactive shell for running queries";

```suggestion
      description = "Terminal-based, interactive shell for running queries";
```
