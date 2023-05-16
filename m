From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] script-directory: init at 1.1.0
Date: Tue, 16 May 2023 19:52:22 +0000
Message-ID: <232287.rc1195630009@nixpkgs.nixlore.dev>
In-Reply-To: <232287.patch.3f2c8888edda@nixpkgs.nixlore.dev>
References: <232287@nixpkgs.nixlore.dev> <232287.patch.3f2c8888edda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232287#discussion_r1195630009
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/script-directory/default.nix b/pkgs/tools/misc/script-directory/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "A cozy nest for your scripts";
> +    homepage = "https://github.com/ianthehenry/sd";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ janik ];
> +  };

```suggestion
    mainProgram = "sd";
  };
```
