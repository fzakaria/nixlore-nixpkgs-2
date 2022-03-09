From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-music-kontrollers: init
Date: Wed, 09 Mar 2022 15:48:18 +0000
Message-ID: <106822.rc822800355@nixpkgs.nixlore.dev>
In-Reply-To: <106822.patch.3de1c0516f8b@nixpkgs.nixlore.dev>
References: <106822@nixpkgs.nixlore.dev> <106822.patch.3de1c0516f8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106822#discussion_r822800355
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/lv2lint/default.nix b/pkgs/applications/audio/lv2lint/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ pkg-config meson ninja ];
> +  buildInputs = [ lv2 lilv curl libelf ];
> +
> +  meta = with lib; {
> +    homepage    = "https://open-music-kontrollers.ch/lv2/${pname}:";
> +    license     = licenses.artistic2;

```suggestion
    homepage = "https://open-music-kontrollers.ch/lv2/${pname}:";
    license = licenses.artistic2;
```
What are the extra spaces for?
