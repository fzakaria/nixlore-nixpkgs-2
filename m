From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blanket: init at 0.5.0
Date: Wed, 29 Sep 2021 08:25:19 +0000
Message-ID: <139850.rc718272873@nixpkgs.nixlore.dev>
In-Reply-To: <139850.patch.38d13a6015c7@nixpkgs.nixlore.dev>
References: <139850@nixpkgs.nixlore.dev> <139850.patch.38d13a6015c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139850#discussion_r718272873
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/blanket/default.nix b/pkgs/applications/audio/blanket/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  postPatch = ''
> +    patchShebangs build-aux/meson/postinstall.py
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/rafaelmardojai/blanket";
> +    description = " Listen to different sounds";

```suggestion
    description = "Listen to different sounds";
```
