From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] kotlin-language-server: init at 0.7.0
Date: Mon, 23 Nov 2020 22:46:10 +0000
Message-ID: <103865.rc529044976@nixpkgs.nixlore.dev>
In-Reply-To: <103865@nixpkgs.nixlore.dev>
References: <103865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103865#discussion_r529044976
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kotlin-language-server/default.nix b/pkgs/development/tools/kotlin-language-server/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    '';
> +
> +    meta = {
> +        description = "Kotlin LSP Server";
> +        homepage = "https://github.com/fwcd/kotlin-language-server";
> +        maintainers = [stdenv.lib.maintainers.enderger];
> +        license = stdenv.lib.licenses.mit;
> +    };

```suggestion
    meta = with stdenv.lib; {
        description = "Intelligent Kotlin support for any editor/IDE using the Language Server Protocol";
        homepage = "https://github.com/fwcd/kotlin-language-server";
        maintainers = with maintainers; [ enderger ];
        license = licenses.mit;
    };
```
