From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] confy: init at 0.6.4
Date: Mon, 13 Mar 2023 15:48:04 +0000
Message-ID: <215701.rc1134197935@nixpkgs.nixlore.dev>
In-Reply-To: <215701.patch.cb24745b7f02@nixpkgs.nixlore.dev>
References: <215701@nixpkgs.nixlore.dev> <215701.patch.cb24745b7f02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215701#discussion_r1134197935
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/confy/default.nix b/pkgs/applications/misc/confy/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +      icalendar
> +      pygobject3
> +    ]))
> +  ];
> +
> +  postPatch = ''
> +    # Remove executable bits so that meson runs the script with our Python interpreter
> +    chmod 644 build-aux/meson/postinstall.py

```suggestion
    chmod -x build-aux/meson/postinstall.py
```
