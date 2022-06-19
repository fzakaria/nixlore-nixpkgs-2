From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lexend: init at 0.pre+date=2022-01-27
Date: Sun, 19 Jun 2022 12:51:35 +0000
Message-ID: <178231.rc901102043@nixpkgs.nixlore.dev>
In-Reply-To: <178231.patch.5b70697f7ba0@nixpkgs.nixlore.dev>
References: <178231@nixpkgs.nixlore.dev> <178231.patch.5b70697f7ba0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178231#discussion_r901102043
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/lexend/default.nix b/pkgs/data/fonts/lexend/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  '';
> +
> +  meta = {
> +    homepage = "https://www.lexend.com";
> +    description = "A variable font family designed to aid in reading proficiency.";
> +    license = lib.licenses.ofl;
> +    platforms = lib.platforms.all;
> +    maintainers = [ lib.maintainers.fufexan ];

```suggestion
  meta = with lib; {
    homepage = "https://www.lexend.com";
    description = "A variable font family designed to aid in reading proficiency";
    license = licenses.ofl;
    platforms = platforms.all;
    maintainers = with maintainers; [ fufexan ];
```
