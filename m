From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sapling: init at 0.1.20221118-210929-cfbb68aa
Date: Sun, 20 Nov 2022 20:35:29 +0000
Message-ID: <201798.rc1027349378@nixpkgs.nixlore.dev>
In-Reply-To: <201798.patch.aa26df57387e@nixpkgs.nixlore.dev>
References: <201798@nixpkgs.nixlore.dev> <201798.patch.aa26df57387e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201798#discussion_r1027349378
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sapling/default.nix b/pkgs/applications/version-management/sapling/default.nix
> @@ -0,0 +1,164 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "A Scalable, User-Friendly Source Control System";
> +    homepage = "https://sapling-scm.com";
> +    license = licenses.gpl2Only;
> +    maintainers = with maintainers; [ pbar ];
> +    platforms = platforms.linux;

Suggestion:

```nix
mainProgram = "sl";
```
This allows the usage of `nix run nixpkgs#sapling`.
