From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wibo: init at 0.2.0
Date: Fri, 08 Jul 2022 01:01:28 +0000
Message-ID: <180312.rc916379559@nixpkgs.nixlore.dev>
In-Reply-To: <180312.patch.447e562f815e@nixpkgs.nixlore.dev>
References: <180312@nixpkgs.nixlore.dev> <180312.patch.447e562f815e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180312#discussion_r916379559
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/wibo/default.nix b/pkgs/applications/emulators/wibo/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +  ];
> +
> +  meta = with lib; {
> +    description = "quick-and-dirty wrapper to run 32-bit windows EXEs on linux";

```suggestion
    description = "Quick-and-dirty wrapper to run 32-bit windows EXEs on linux";
```
