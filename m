From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plasma-theme-switcher: init at 0.1
Date: Wed, 16 Feb 2022 01:48:58 +0000
Message-ID: <160183.rc807465702@nixpkgs.nixlore.dev>
In-Reply-To: <160183.patch.50e6588e384b@nixpkgs.nixlore.dev>
References: <160183@nixpkgs.nixlore.dev> <160183.patch.50e6588e384b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160183#discussion_r807465702
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/plasma-theme-switcher/default.nix b/pkgs/applications/misc/plasma-theme-switcher/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    cp plasma-theme $out/bin
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/maldoinc/plasma-theme-switcher/";
> +    description = "A KDE Plasma theme switcher";
> +    license = with lib.licenses; [ gpl2Only ];
> +    maintainers = with lib.maintainers; [ kevink ];

```suggestion
  meta = with lib; {
    homepage = "https://github.com/maldoinc/plasma-theme-switcher/";
    description = "A KDE Plasma theme switcher";
    license = with licenses; [ gpl2Only ];
    maintainers = with maintainers; [ kevink ];
```
