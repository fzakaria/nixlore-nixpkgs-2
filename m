From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] insulator2: init at 2.12.2
Date: Mon, 25 Sep 2023 17:10:57 +0000
Message-ID: <256675.rc1336176740@nixpkgs.nixlore.dev>
In-Reply-To: <256675.patch.60fa50c058fc@nixpkgs.nixlore.dev>
References: <256675@nixpkgs.nixlore.dev> <256675.patch.60fa50c058fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256675#discussion_r1336176740
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/insulator2/default.nix b/pkgs/applications/misc/insulator2/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +    freetype
> +    libsoup
> +    gtk3
> +    webkitgtk
> +  ];
> +
> +  meta = with lib; {
> +    description = "A client UI to inspect Kafka topics, consume, produce and much more.";

This needs to conform to the [pkgs/CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes)

> meta.description must: Not end with a period (or any punctuation for that matter).

```suggestion
    description = "A client UI to inspect Kafka topics, consume, produce and much more";
```
