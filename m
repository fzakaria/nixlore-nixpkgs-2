From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wails: init at 2.0.0-beta.33
Date: Sun, 06 Mar 2022 15:53:32 +0000
Message-ID: <162947.rc820252566@nixpkgs.nixlore.dev>
In-Reply-To: <162947.patch.6e3286cc6365@nixpkgs.nixlore.dev>
References: <162947@nixpkgs.nixlore.dev> <162947.patch.6e3286cc6365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162947#discussion_r820252566
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wails/default.nix b/pkgs/development/tools/wails/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    description = "Build applications using Go + HTML + CSS + JS";
> +    homepage = "https://wails.io";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ianmjones ];
> +    platforms = platforms.linux;

```suggestion
    platforms = platforms.all;
    broken = platforms.darwin;
```
So this then?
