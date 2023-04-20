From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typescript-formatter: init at 7.2.2
Date: Thu, 20 Apr 2023 11:26:45 +0000
Message-ID: <225280.rc1172451658@nixpkgs.nixlore.dev>
In-Reply-To: <225280.patch.e9694fdaf92a@nixpkgs.nixlore.dev>
References: <225280@nixpkgs.nixlore.dev> <225280.patch.e9694fdaf92a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225280#discussion_r1172451658
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/typescript-formatter/default.nix b/pkgs/development/tools/typescript-formatter/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {
> +    description = "A TypeScript code formatter powered by TypeScript Compiler Service";
> +    homepage = "https://github.com/vvakame/typescript-formatter";
> +    maintainers = [ maintainers.ocfox ];
> +    license = licenses.mit;

```suggestion
    changelog = "https://github.com/vvakame/typescript-formatter/blob/${version}/CHANGELOG.md";
    license = licenses.mit;
    mainProgram = "tsfmt";
```
