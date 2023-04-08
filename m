From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sweet-nova: init at unstable-2023-04-02
Date: Sat, 08 Apr 2023 22:17:10 +0000
Message-ID: <225161.rc1161164253@nixpkgs.nixlore.dev>
In-Reply-To: <225161.rc1161133131@nixpkgs.nixlore.dev>
References: <225161@nixpkgs.nixlore.dev> <225161.rc1161133131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225161#discussion_r1161164253
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/sweet-nova/default.nix b/pkgs/data/themes/sweet-nova/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    mv cursors icons
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -d $out/share
> +    cp -r Kvantum aurorae color-schemes icons konsole plasma sddm $out/share

By looking at the already existent code for Sweet, it puts things at share/themes. Does it work?
