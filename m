From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rshim for Nvidia BlueField
Date: Fri, 12 May 2023 17:00:21 +0000
Message-ID: <231481.rc1192609468@nixpkgs.nixlore.dev>
In-Reply-To: <231481.patch.5435eaaa4d34@nixpkgs.nixlore.dev>
References: <231481@nixpkgs.nixlore.dev> <231481.patch.5435eaaa4d34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231481#discussion_r1192609468
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rshim-user-space/default.nix b/pkgs/tools/misc/rshim-user-space/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p "$out"/bin
> +    cp -a src/rshim "$out"/bin/
> +  '';
> +
> +  meta = with lib; {
> +    description = "user-space rshim driver for the BlueField SoC";

```suggestion
    description = "User-space rshim driver for the BlueField SoC";
```
