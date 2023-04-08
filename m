From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sweet-nova: init at unstable-2023-04-02
Date: Sat, 08 Apr 2023 15:36:04 +0000
Message-ID: <225161.rc1161125754@nixpkgs.nixlore.dev>
In-Reply-To: <225161.patch.6a8865ef3ea7@nixpkgs.nixlore.dev>
References: <225161@nixpkgs.nixlore.dev> <225161.patch.6a8865ef3ea7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225161#discussion_r1161125754
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/sweet-nova/default.nix b/pkgs/data/themes/sweet-nova/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    install -d $out/share
> +    cp -r Kvantum $out/share
> +    cp -r aurorae $out/share
> +    cp -r color-schemes $out/share
> +    cp -r icons $out/share
> +    cp -r konsole $out/share
> +    cp -r plasma $out/share
> +    cp -r sddm $out/share

Why not

```suggestion
    cp -r Kvantum aurorae color-schemes icons konsole plasma sddm $out/share/sweet-nova/
```

?
