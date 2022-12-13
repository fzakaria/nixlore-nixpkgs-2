From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] norminette: init at 3.3.51
Date: Tue, 13 Dec 2022 16:25:43 +0000
Message-ID: <205188.rc1047401096@nixpkgs.nixlore.dev>
In-Reply-To: <205188.patch.27fefe56f4bd@nixpkgs.nixlore.dev>
References: <205188@nixpkgs.nixlore.dev> <205188.patch.27fefe56f4bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205188#discussion_r1047401096
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/norminette/default.nix b/pkgs/development/tools/norminette/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Open source norminette to apply 42's norme to C files";
> +    homepage = "https://github.com/42School/norminette";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ wegank ];
> +    platforms = platforms.unix;

```suggestion
```
default for buildPythonApplication
