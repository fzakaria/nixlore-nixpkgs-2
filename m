From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3-cycle-focus: init at unstable-2021-09-27
Date: Sun, 30 Apr 2023 13:35:41 +0000
Message-ID: <229122.rc1181232987@nixpkgs.nixlore.dev>
In-Reply-To: <229122.patch.a4bab9f01985@nixpkgs.nixlore.dev>
References: <229122@nixpkgs.nixlore.dev> <229122.patch.a4bab9f01985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229122#discussion_r1181232987
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/cycle-focus.nix b/pkgs/applications/window-managers/i3/cycle-focus.nix
> @@ -0,0 +1,26 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-9glaxThm/ovgvUWCyrycS/Oe5t8iN5P38fF5vO5awQE=";
> +
> +  meta = with lib; {
> +    description = "A simple tool to cyclically switch between the windows on the active workspace";
> +    homepage = "https://github.com/TheDoctor314/i3-cycle-focus";
> +    license = licenses.publicDomain;

```suggestion
    license = licenses.unlicense;
```
