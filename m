From: "ctem" <ctem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ossia-score: init at 3.1.11
Date: Wed, 28 Sep 2022 10:07:04 +0000
Message-ID: <174802.rc982209927@nixpkgs.nixlore.dev>
In-Reply-To: <174802.patch.3027e0be1b75@nixpkgs.nixlore.dev>
References: <174802@nixpkgs.nixlore.dev> <174802.patch.3027e0be1b75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174802#discussion_r982209927
X-GitHub-Login: ctem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ossia-score/default.nix b/pkgs/applications/audio/ossia-score/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +    qtbase
> +    qtdeclarative
> +    qtquickcontrols2
> +    qtserialport
> +    # qtshadertools
> +    qtsvg
> +    qtwebsockets
> +    suil

```suggestion
    suil-qt5
```
