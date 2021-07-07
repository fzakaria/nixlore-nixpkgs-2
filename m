From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnd-tools: init at unstable-2021-02-18
Date: Wed, 07 Jul 2021 21:30:55 +0000
Message-ID: <129496.rc665719217@nixpkgs.nixlore.dev>
In-Reply-To: <129496.patch.d048338e951f@nixpkgs.nixlore.dev>
References: <129496@nixpkgs.nixlore.dev> <129496.patch.d048338e951f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129496#discussion_r665719217
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dnd-tools/default.nix b/pkgs/applications/misc/dnd-tools/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/savagezen/dnd-tools";
> +    description = "A set of interactive command line tools for Dungeons and Dragons 5th Edition";
> +    license = licenses.agpl3Only;
> +    maintainers = [ maintainers.urlordjames ];
> +    platforms = platforms.all;

```suggestion
```
