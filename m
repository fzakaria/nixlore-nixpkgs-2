From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] komikku: 1.17.0 -> 1.18.0
Date: Fri, 14 Apr 2023 10:46:43 +0000
Message-ID: <226016.rc1166680672@nixpkgs.nixlore.dev>
In-Reply-To: <226016.patch.061c73430196@nixpkgs.nixlore.dev>
References: <226016@nixpkgs.nixlore.dev> <226016.patch.061c73430196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226016#discussion_r1166680672
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/komikku/default.nix b/pkgs/applications/graphics/komikku/default.nix
> @@ -19,29 +19,17 @@
> [...]
>      owner = "valos";
>      repo = "Komikku";
>      rev = "v${version}";
> -    hash = "sha256-DxW9uefY6Fks3qSUeLMp3BB85SfLgzwBr4KO9do2y2o=";
> +    hash = "sha256-suqoYV+YsbCB7sUNzds6OoEMH9KO3bt2udok6oXXyls=";
>    };
>  
> -  patches = [

I removed @chuangzhu's `patches` as they were merged upstream.
