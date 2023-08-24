From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djenrandom: init at 1.0
Date: Thu, 24 Aug 2023 14:47:50 +0000
Message-ID: <245757.rc1304454858@nixpkgs.nixlore.dev>
In-Reply-To: <245757.patch.33c4d1eba0dc@nixpkgs.nixlore.dev>
References: <245757@nixpkgs.nixlore.dev> <245757.patch.33c4d1eba0dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245757#discussion_r1304454858
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/djenrandom/default.nix b/pkgs/tools/misc/djenrandom/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  '';
> +
> +  meta = {
> +    homepage = "http://www.deadhat.com/";
> +    description = ''A C program to generate random data using several random models,
> +      with parameterized non uniformities and flexible output formats'';
> +    license = lib.licenses.gpl2Only;
> +    #djenrandom uses x86 specific instructions, therefore we can only compile for the x86 architechture

```suggestion
    # djenrandom uses x86 specific instructions, therefore we can only compile for the x86 architechture
```
