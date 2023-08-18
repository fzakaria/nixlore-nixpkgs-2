From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig-shell-completions: init at unstable-2023-08-17
Date: Fri, 18 Aug 2023 10:00:30 +0000
Message-ID: <249903.rc1298267754@nixpkgs.nixlore.dev>
In-Reply-To: <249903.patch.aac1ae78740a@nixpkgs.nixlore.dev>
References: <249903@nixpkgs.nixlore.dev> <249903.patch.aac1ae78740a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249903#discussion_r1298267754
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/shell-completions.nix b/pkgs/development/compilers/zig/shell-completions.nix
> @@ -0,0 +1,30 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/ziglang/shell-completions";
> +    description = "Shell completions for the Zig compiler";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ aaronjheng ];
> +  };

```suggestion
    platforms = platforms.all;
  };
```
