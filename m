From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sed-opal-unlocker: init at 1.0.0
Date: Thu, 30 Jul 2020 21:11:22 +0000
Message-ID: <89518.rc463273594@nixpkgs.nixlore.dev>
In-Reply-To: <89518.patch.7dd83e5723a3@nixpkgs.nixlore.dev>
References: <89518@nixpkgs.nixlore.dev> <89518.patch.7dd83e5723a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89518#discussion_r463273594
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sed-opal-unlocker/default.nix b/pkgs/tools/security/sed-opal-unlocker/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +      mkdir -p $out/bin
> +      cp sedutil-passhasher.py $out/bin/sedutil-passhasher
> +    '';
> +  };
> +
> +  sed-opal-unlocker = stdenv.mkDerivation {
> +    inherit version src;
> +    name = "sed-opal-unlocker";

```suggestion
    pname = "sed-opal-unlocker";
```
