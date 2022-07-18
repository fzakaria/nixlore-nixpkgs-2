From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcptt: init at 2.5.3
Date: Mon, 18 Jul 2022 11:45:11 +0000
Message-ID: <181863.rc923274394@nixpkgs.nixlore.dev>
In-Reply-To: <181863.r1041716753@nixpkgs.nixlore.dev>
References: <181863@nixpkgs.nixlore.dev> <181863.r1041716753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181863#discussion_r923274394
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rcptt/default.nix b/pkgs/applications/editors/rcptt/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +    longDescription = ''
> +      RCP Testing Tool is a project for GUI testing automation of Eclipse-based applications.
> +      RCPTT is fully aware about Eclipse Platform's internals, hiding this complexity from end users
> +      and allowing QA engineers to create highly reliable UI tests at great pace.
> +    '';
> +    maintainers = with lib.maintainers; [ngiger];
> +    license = lib.licenses.epl20;
> +    sourceProvenance = with lib.sourceTypes; [binaryNativeCode];

```suggestion
    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
```
