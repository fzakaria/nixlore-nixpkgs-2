From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] critcl: init at 3.2, use in tcllib
Date: Fri, 20 Oct 2023 13:13:54 +0000
Message-ID: <259346.rc1366960080@nixpkgs.nixlore.dev>
In-Reply-To: <259346.patch.f5ac67c84073@nixpkgs.nixlore.dev>
References: <259346@nixpkgs.nixlore.dev> <259346.patch.f5ac67c84073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259346#discussion_r1366960080
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/critcl/default.nix b/pkgs/development/compilers/critcl/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Easily embed C code in Tcl";
> +    homepage = "https://andreas-kupries.github.io/critcl/";
> +    license = licenses.tcltk;
> +    maintainers = with maintainers; [ fgaz ];

```suggestion
    mainProgram = "critcl";
    maintainers = with maintainers; [ fgaz ];
```
?
