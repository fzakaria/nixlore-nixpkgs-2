From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tiltfive: init at 1.3.2
Date: Wed, 14 Jun 2023 13:10:30 +0000
Message-ID: <236695.rc1229596429@nixpkgs.nixlore.dev>
In-Reply-To: <236695.patch.302d6799455d@nixpkgs.nixlore.dev>
References: <236695@nixpkgs.nixlore.dev> <236695.patch.302d6799455d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236695#discussion_r1229596429
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/tiltfive/sdk.nix b/pkgs/games/tiltfive/sdk.nix
> @@ -0,0 +1,45 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Tilt Five™ Glasses SDK";
> +    homepage = "https://docs.tiltfive.com/index.html";
> +    # Non-redistributable. See: license_sdk_en.txt, 2.1.2.
> +    license = with licenses; unfree;

```suggestion
    license = licenses.unfree;
```
