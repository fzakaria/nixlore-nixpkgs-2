From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apktool: 2.8.0 -> 2.8.1 and use free aapt
Date: Tue, 25 Jul 2023 10:02:56 +0000
Message-ID: <245029.rc1273303398@nixpkgs.nixlore.dev>
In-Reply-To: <245029.patch.a660f5bcb50f@nixpkgs.nixlore.dev>
References: <245029@nixpkgs.nixlore.dev> <245029.patch.a660f5bcb50f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245029#discussion_r1273303398
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/aapt/default.nix b/pkgs/development/tools/aapt/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  installPhase = ''
> +    install -D aapt2 $out/bin/aapt2
> +  '';
> +
> +  meta = with lib; {
> +    description = "A build tool that compiles and packages Android app's resources";
> +    homepage = "https://developer.android.com/tools/aapt2";
> +    sourceProvenance = with sourceTypes; [ binaryBytecode ];

```suggestion
```
