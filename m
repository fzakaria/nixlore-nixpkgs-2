From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aeskeyfind: init at 1.0
Date: Mon, 04 Apr 2022 15:45:52 +0000
Message-ID: <166420.rc841890981@nixpkgs.nixlore.dev>
In-Reply-To: <166420.patch.f26d63e26524@nixpkgs.nixlore.dev>
References: <166420@nixpkgs.nixlore.dev> <166420.patch.f26d63e26524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166420#discussion_r841890981
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/aeskeyfind/default.nix b/pkgs/tools/security/aeskeyfind/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    cp aeskeyfind $out/bin
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Locates 128-bit and 256-bit AES keys in a captured memory image";
> +    homepage = "https://citp.princeton.edu/our-work/memory/";
> +    license = bsd3;

```suggestion
    license = licenses.bsd3;
```
Whoops, forgot something…
