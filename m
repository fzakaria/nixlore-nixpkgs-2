From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roam-research: add aarch64-darwin and x86_64-darwin support
Date: Sat, 30 Sep 2023 23:29:18 +0000
Message-ID: <258236.rc1342019559@nixpkgs.nixlore.dev>
In-Reply-To: <258236.patch.2d97d78d9d55@nixpkgs.nixlore.dev>
References: <258236@nixpkgs.nixlore.dev> <258236.patch.2d97d78d9d55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258236#discussion_r1342019559
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/roam-research/darwin.nix b/pkgs/applications/office/roam-research/darwin.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +    mkdir -p $out/bin
> +    ln -s "$out/Applications/${appName}.app/Contents/MacOS/${appName}" "$out/bin/${appName}"
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "A note-taking tool for networked thought.";

```suggestion
    description = "A note-taking tool for networked thought";
```
