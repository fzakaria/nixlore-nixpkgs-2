From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytui-music: init at 2.0.0-rc1
Date: Fri, 22 Sep 2023 14:34:39 +0000
Message-ID: <256702.rc1334467061@nixpkgs.nixlore.dev>
In-Reply-To: <256702.patch.66733f9113ec@nixpkgs.nixlore.dev>
References: <256702@nixpkgs.nixlore.dev> <256702.patch.66733f9113ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256702#discussion_r1334467061
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/ytui-music/package.nix b/pkgs/by-name/yt/ytui-music/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Youtube client in terminal for music ( lightweight youtube client";
> +    homepage = "https://github.com/sudipghimire533/ytui-music";
> +    license = licenses.gpl2Only;
> +    maintainers = with maintainers; [ kashw2 ];
> +    platforms = platforms.all;

we can use `buildRustPackage`'s default here
```suggestion
```
