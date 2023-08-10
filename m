From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djenrandom: init at 1.0
Date: Thu, 10 Aug 2023 20:21:17 +0000
Message-ID: <245757.rc1290639696@nixpkgs.nixlore.dev>
In-Reply-To: <245757.patch.33c4d1eba0dc@nixpkgs.nixlore.dev>
References: <245757@nixpkgs.nixlore.dev> <245757.patch.33c4d1eba0dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245757#discussion_r1290639696
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/djenrandom/default.nix b/pkgs/tools/misc/djenrandom/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    mkdir -p $out/bin
> +    cp djenrandom $out/bin
> +  '';
> +
> +  meta = {
> +    homepage = "http://www.deadhat.com/";
> +    description = "A C program to generate random data using several random models, with parameterized non uniformities and flexible output formats";
> +    license = with lib.licenses; [ gpl2Only ];

```suggestion
    license = lib.licenses.gpl2Only;
```
