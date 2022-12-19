From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] extism-cli: init at 0.1.0
Date: Mon, 19 Dec 2022 01:09:28 +0000
Message-ID: <206786.rc1051706858@nixpkgs.nixlore.dev>
In-Reply-To: <206786.patch.f240364f7318@nixpkgs.nixlore.dev>
References: <206786@nixpkgs.nixlore.dev> <206786.patch.f240364f7318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206786#discussion_r1051706858
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/extism-cli/default.nix b/pkgs/development/tools/extism-cli/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "The extism CLI is used to manage Extism installations";
> +    homepage = "https://github.com/extism/cli";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ borlaag ];

```suggestion
    maintainers = with maintainers; [ borlaag ];
    platforms = platforms.all;
```
