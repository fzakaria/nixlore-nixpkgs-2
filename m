From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-music-kontrollers: init
Date: Tue, 25 May 2021 02:06:09 +0000
Message-ID: <106822.rc638402703@nixpkgs.nixlore.dev>
In-Reply-To: <106822.patch.3de1c0516f8b@nixpkgs.nixlore.dev>
References: <106822@nixpkgs.nixlore.dev> <106822.patch.3de1c0516f8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106822#discussion_r638402703
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/lv2lint/default.nix b/pkgs/applications/audio/lv2lint/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  nativeBuildInputs = [ pkg-config meson ninja ];
> +  buildInputs = [ lv2 lilv curl libelf ];
> +
> +  meta = with lib; {
> +    homepage    = "https://open-music-kontrollers.ch/lv2/${pname}:";
> +    license     = licenses.artistic2;
> +    maintainers = [ maintainers.magnetophon ];
> +    platforms = with platforms; all;

```suggestion
    platforms = platforms.all;
```
