From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msfpc: init at 1.4.5
Date: Wed, 03 Aug 2022 21:12:10 +0000
Message-ID: <185047.rc937142640@nixpkgs.nixlore.dev>
In-Reply-To: <185047.patch.0fd69cf8de2c@nixpkgs.nixlore.dev>
References: <185047@nixpkgs.nixlore.dev> <185047.patch.0fd69cf8de2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185047#discussion_r937142640
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/msfpc/default.nix b/pkgs/tools/security/msfpc/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  nativeBuildInputs = [
> +    makeWrapper
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 msfpc.sh $out/bin/${pname}

```suggestion
    install -Dm755 msfpc.sh $out/bin/msfpc
```
