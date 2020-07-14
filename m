From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kcollectd: init at 0.11.99.0
Date: Tue, 14 Jul 2020 15:42:22 +0000
Message-ID: <93118.rc454453527@nixpkgs.nixlore.dev>
In-Reply-To: <93118.patch.7e90346e1605@nixpkgs.nixlore.dev>
References: <93118@nixpkgs.nixlore.dev> <93118.patch.7e90346e1605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93118#discussion_r454453527
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/kcollectd/default.nix b/pkgs/tools/misc/kcollectd/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    ki18n
> +    kguiaddons
> +    boost
> +    rrdtool
> +  ];
> +
> +  meta = with lib; {
> +    description = "A graphical frontend to collectd";

```suggestion
    description = "A graphical frontend to collectd";
    homepage = "https://www.antonioerusso.com/projects/kcollectd/";
```
