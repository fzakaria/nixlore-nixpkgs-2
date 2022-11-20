From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sapling: init at 0.1.20221118-210929-cfbb68aa
Date: Sun, 20 Nov 2022 06:04:10 +0000
Message-ID: <201798.rc1027231085@nixpkgs.nixlore.dev>
In-Reply-To: <201798.patch.aa26df57387e@nixpkgs.nixlore.dev>
References: <201798@nixpkgs.nixlore.dev> <201798.patch.aa26df57387e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201798#discussion_r1027231085
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sapling/default.nix b/pkgs/applications/version-management/sapling/default.nix
> @@ -0,0 +1,166 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "A Scalable, User-Friendly Source Control System";
> +    homepage = "https://sapling-scm.com";
> +    license = licenses.gpl2Only;
> +    maintainers = with maintainers; [ pbar ];
> +    platforms = platforms.unix;

```suggestion
    platforms = platforms.linux;
```
fails with cryptic linking error on darwin
