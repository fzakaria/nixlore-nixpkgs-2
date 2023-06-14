From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Wed, 14 Jun 2023 06:28:23 +0000
Message-ID: <231951.rc1229076795@nixpkgs.nixlore.dev>
In-Reply-To: <231951@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#discussion_r1229076795
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/lanzaboote/tool.nix b/pkgs/tools/system/lanzaboote/tool.nix
> @@ -0,0 +1,67 @@
> [...]
> +  nativeCheckInputs = [
> +    binutils-unwrapped
> +    sbsigntool
> +  ];
> +
> +  meta = with lib; {
> +    description = "Lanzaboote UEFI tooling for SecureBoot enablement on NixOS systems";
> +    homepage = "https://github.com/nix-community/lanzaboote";

```suggestion
    homepage = "https://github.com/nix-community/lanzaboote";
    maintainers = with lib.maintainers; [ raitobezarius nikstur ];
```
