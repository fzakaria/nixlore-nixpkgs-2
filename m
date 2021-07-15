From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] remove foxit64 as maintainer
Date: Thu, 15 Jul 2021 17:11:55 +0000
Message-ID: <130284.rc670660497@nixpkgs.nixlore.dev>
In-Reply-To: <130284.patch.c10dc9a12c1b@nixpkgs.nixlore.dev>
References: <130284@nixpkgs.nixlore.dev> <130284.patch.c10dc9a12c1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130284#discussion_r670660497
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gopacked/default.nix b/pkgs/applications/misc/gopacked/default.nix
> @@ -19,7 +19,6 @@ buildGoModule rec {
>      description = "A simple text-based Minecraft modpack manager";
>      license = licenses.agpl3;
>      homepage = src.meta.homepage;
> -    maintainers = with maintainers; [ foxit64 ];
>    };
>  
>  }

```suggestion
    maintainers = with maintainers; [ ];
  };
}
```
