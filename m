From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volta: init at 1.1.1
Date: Wed, 31 May 2023 20:02:57 +0000
Message-ID: <217233.rc1212251510@nixpkgs.nixlore.dev>
In-Reply-To: <217233.patch.7921cbe15b49@nixpkgs.nixlore.dev>
References: <217233@nixpkgs.nixlore.dev> <217233.patch.7921cbe15b49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217233#discussion_r1212251510
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/volta/default.nix b/pkgs/development/tools/volta/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +      switch between Nodes. You can install npm package binaries in your
> +      toolchain without having to periodically reinstall them or figure out why
> +      they’ve stopped working.
> +    '';
> +    homepage = "https://volta.sh/";
> +    changelog = "https://github.com/volta-cli/volta/blob/main/RELEASES.md";
> +    license = with licenses; [bsd2];
> +    maintainers = with maintainers; [fbrs];

```suggestion
    license = with licenses; [ bsd2 ];
    maintainers = with maintainers; [ fbrs ];
```
don't use alejandra. It is very inconsistent with itself and adds a lot of extra space in the beginning of the file while clumsing things here together.
