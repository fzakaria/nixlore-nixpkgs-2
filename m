From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sanctity: init at 1.2.1
Date: Wed, 09 Mar 2022 15:14:50 +0000
Message-ID: <162007.rc822757378@nixpkgs.nixlore.dev>
In-Reply-To: <162007.patch.53e39c44a709@nixpkgs.nixlore.dev>
References: <162007@nixpkgs.nixlore.dev> <162007.patch.53e39c44a709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162007#discussion_r822757378
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/sanctity/default.nix b/pkgs/tools/misc/sanctity/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Test the 16 terminal colors in all combinations";
> +    homepage = "https://codeberg.org/papojari/sanctity";
> +    license = licenses.lgpl3;
> +    platforms = platforms.all;
> +    maintainers = with maintainers; [ papojari ];
> +    mainProgram = "sanctity";

```suggestion
```
this is the default
