From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add package wmderland
Date: Wed, 27 Jan 2021 17:02:08 +0000
Message-ID: <101852.rc565477515@nixpkgs.nixlore.dev>
In-Reply-To: <101852.patch.b248510454fb@nixpkgs.nixlore.dev>
References: <101852@nixpkgs.nixlore.dev> <101852.patch.b248510454fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101852#discussion_r565477515
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wmderlandc/default.nix b/pkgs/applications/window-managers/wmderlandc/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  meta = {
> +    description = "A tiny program to interact with wmderland";
> +    homepage = "https://github.com/aesophor/wmderland/tree/master/ipc-client";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.all;
> +    maintainers = with lib.maintainers; [ takagiy ];
> +  };

```suggestion
  meta = with lib; {
    description = "A tiny program to interact with wmderland";
    homepage = "https://github.com/aesophor/wmderland/tree/master/ipc-client";
    license = licenses.mit;
    platforms = platforms.all;
    maintainers = with maintainers; [ takagiy ];
  };
```
