From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dungeondraft: init at 1.1.0.6
Date: Mon, 04 Sep 2023 03:18:04 +0000
Message-ID: <253034.rc1314400881@nixpkgs.nixlore.dev>
In-Reply-To: <253034.r1608702602@nixpkgs.nixlore.dev>
References: <253034@nixpkgs.nixlore.dev> <253034.r1608702602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253034#discussion_r1314400881
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/dungeondraft/default.nix b/pkgs/applications/graphics/dungeondraft/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    patchelf \
> +      --set-rpath "${libmonoPosixHelperLibPath}" \
> +      $out/opt/Dungeondraft/data_Dungeondraft/Mono/lib/libMonoPosixHelper.so
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://dungeondraft.net/";
> +    description = "A mapmaking tool for Tabletop Roleplaying Games, designed for battlemap scale.";

```suggestion
    description = "A mapmaking tool for Tabletop Roleplaying Games, designed for battlemap scale";
```
