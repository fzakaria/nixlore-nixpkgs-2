From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Evolution etesync
Date: Tue, 20 Jul 2021 12:37:53 +0000
Message-ID: <130686.rc673082757@nixpkgs.nixlore.dev>
In-Reply-To: <130686.patch.7f4f37a0e2b4@nixpkgs.nixlore.dev>
References: <130686@nixpkgs.nixlore.dev> <130686.patch.7f4f37a0e2b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130686#discussion_r673082757
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libetebase/default.nix b/pkgs/development/libraries/libetebase/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  meta = with lib; {
> +    description = "A C library for Etebase";
> +    homepage = "https://github.com/etesync/libetebase/";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ pacman99 ];
> +  };
> +
> +}

```suggestion
  };
}
```
