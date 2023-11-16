From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tidgi: init at 0.9.6
Date: Thu, 16 Nov 2023 15:09:42 +0000
Message-ID: <247713.rc1395868845@nixpkgs.nixlore.dev>
In-Reply-To: <247713.patch.b47308d815a8@nixpkgs.nixlore.dev>
References: <247713@nixpkgs.nixlore.dev> <247713.patch.b47308d815a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247713#discussion_r1395868845
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tidgi/package.nix b/pkgs/by-name/ti/tidgi/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    mkdir -p $out/Applications
> +    cp -r *.app $out/Applications
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Customizable personal knowledge-base with git as backup manager and blogging platform.";

```suggestion
    description = "Customizable personal knowledge-base and blogging platform with git as backup manager";
```
The description reads weirdly. I don't think git serves as the blogging platform, right?
