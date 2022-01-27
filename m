From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qelectrotech: init at 0.8.0
Date: Thu, 27 Jan 2022 13:27:32 +0000
Message-ID: <156926.rc793603360@nixpkgs.nixlore.dev>
In-Reply-To: <156926.patch.946aa7b5bd5f@nixpkgs.nixlore.dev>
References: <156926@nixpkgs.nixlore.dev> <156926.patch.946aa7b5bd5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156926#discussion_r793603360
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/qelectrotech/default.nix b/pkgs/applications/misc/qelectrotech/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    mkdir -p $out/share/icons/hicolor
> +    cp -r ico $out/share/icons/hicolor
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "a free software to create electric diagrams";

Minor nitpick: descriptions should start capitalized. Also it isn't a valid English sentence...

```suggestion
    description = "Free software to create electric diagrams";
```
