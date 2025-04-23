From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dungeondraft: init at 1.1.0.6
Date: Wed, 23 Apr 2025 08:18:10 +0000
Message-ID: <253034.rc2055508885@nixpkgs.nixlore.dev>
In-Reply-To: <253034.patch.d6f1141c09a7@nixpkgs.nixlore.dev>
References: <253034@nixpkgs.nixlore.dev> <253034.patch.d6f1141c09a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253034#discussion_r2055508885
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/dungeondraft/package.nix b/pkgs/by-name/du/dungeondraft/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://dungeondraft.net/";
> +    description = "A mapmaking tool for Tabletop Roleplaying Games, designed for battlemap scale";
> +    license = lib.licenses.unfree;
> +    platforms = [ "x86_64-linux" ];
> +    maintainers = with lib.maintainers; [ jsusk ];
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];

```suggestion
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
    mainProgram = "Dungeondraft.x86_64";
```
