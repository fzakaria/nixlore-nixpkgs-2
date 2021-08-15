From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tagutil: init at 3.1
Date: Sun, 15 Aug 2021 07:56:51 +0000
Message-ID: <134117.rc689048409@nixpkgs.nixlore.dev>
In-Reply-To: <134117.patch.be20f5161153@nixpkgs.nixlore.dev>
References: <134117@nixpkgs.nixlore.dev> <134117.patch.be20f5161153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134117#discussion_r689048409
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/tagutil/default.nix b/pkgs/applications/audio/tagutil/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    libyaml
> +    jansson
> +    taglib
> +    zlib
> +  ];
> +
> +  meta = with lib; {
> +    description = "Scriptable music files tags tool and editor.";

```suggestion
    description = "Scriptable music files tags tool and editor";
```

see https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes
