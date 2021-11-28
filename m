From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todoist: 0.15.0 -> 0.16.0
Date: Sun, 28 Nov 2021 14:39:40 +0000
Message-ID: <147686.rc757906336@nixpkgs.nixlore.dev>
In-Reply-To: <147686.patch.079827e8c3cc@nixpkgs.nixlore.dev>
References: <147686@nixpkgs.nixlore.dev> <147686.patch.079827e8c3cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147686#discussion_r757906336
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/todoist/default.nix b/pkgs/applications/misc/todoist/default.nix
> @@ -2,19 +2,23 @@
> [...]
>    };
>  
> -  vendorSha256 = "0cznb8glh36dwyyn1gx1ggkwa9zffrrxg52k78brnaczsl0rsmky";
> +  vendorSha256 = "sha256-ly+OcRo8tGeNX4FnqNVaqjPx/A1FALOnScxs04lIOiU=";
>  
>    doCheck = false;
>  
> +  prePatch = ''

```suggestion
  postPatch = ''
```
