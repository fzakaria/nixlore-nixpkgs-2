From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authy: init at 1.8.3
Date: Thu, 18 Feb 2021 02:52:50 +0000
Message-ID: <113307.rc578091376@nixpkgs.nixlore.dev>
In-Reply-To: <113307.patch.8e372cdfab65@nixpkgs.nixlore.dev>
References: <113307@nixpkgs.nixlore.dev> <113307.patch.8e372cdfab65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113307#discussion_r578091376
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/authy/default.nix b/pkgs/applications/misc/authy/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +    makeWrapper ${electron}/bin/electron $out/bin/${pname} \
> +      --add-flags $out/resources/app.asar
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://www.authy.com";
> +    description = "Twilio Authy two factor authentication desktop application";
> +    license = lib.licenses.unfree;

```suggestion
    license = licenses.unfree;
```
