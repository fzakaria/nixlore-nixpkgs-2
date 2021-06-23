From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] materia-kde-theme: init at 20210612
Date: Wed, 23 Jun 2021 11:07:53 +0000
Message-ID: <127873.rc656990914@nixpkgs.nixlore.dev>
In-Reply-To: <127873.patch.52bc9372bfab@nixpkgs.nixlore.dev>
References: <127873@nixpkgs.nixlore.dev> <127873.patch.52bc9372bfab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127873#discussion_r656990914
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/materia-kde/default.nix b/pkgs/data/themes/materia-kde/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  ouputHash = "Xvr2yoIcErt5tCvwonSDN696juc9S9/F/RkAQgrIXOM=";
> +
> +  meta = {
> +    description = "A port of the materia theme for Plasma";
> +    homepage = "https://git.io/materia-kde";
> +    license = lib.licenses.gpl3;
> +    maintainers = [ lib.maintainers.diffumist ];
> +    platforms = lib.platforms.all;

```suggestion
  meta = with lib; {
    description = "A port of the materia theme for Plasma";
    homepage = "https://github.com/PapirusDevelopmentTeam/materia-kde";
    license = licenses.gpl3;
    maintainers = [ maintainers.diffumist ];
    platforms = platforms.all;
```
