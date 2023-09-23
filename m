From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luastatus: init at 0.6.0
Date: Sat, 23 Sep 2023 00:32:34 +0000
Message-ID: <256033.rc1334893721@nixpkgs.nixlore.dev>
In-Reply-To: <256033.patch.3d6d68ea47b0@nixpkgs.nixlore.dev>
References: <256033@nixpkgs.nixlore.dev> <256033.patch.3d6d68ea47b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256033#discussion_r1334893721
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luastatus/package.nix b/pkgs/by-name/lu/luastatus/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Universal status bar content generator";
> +    homepage = "https://github.com/shdown/luastatus";
> +    changelog = "https://github.com/shdown/luastatus/releases/tag/${finalAttrs.version}";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ kashw2 ];

```suggestion
    maintainers = with maintainers; [ kashw2 ];
    platforms = platforms.linux;
```
