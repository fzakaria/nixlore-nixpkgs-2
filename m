From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flix: init at 0.35.0
Date: Thu, 20 Apr 2023 23:00:12 +0000
Message-ID: <227034.rc1173160708@nixpkgs.nixlore.dev>
In-Reply-To: <227034.patch.96ef49014708@nixpkgs.nixlore.dev>
References: <227034@nixpkgs.nixlore.dev> <227034.patch.96ef49014708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227034#discussion_r1173160708
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flix/default.nix b/pkgs/development/compilers/flix/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "The Flix Programming Language";
> +    homepage = "https://github.com/flix/flix";
> +    sourceProvenance = with sourceTypes; [ binaryBytecode ];
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ athas ];
> +    platforms = platforms.all;

```suggestion
    inherit (jre.meta) platforms;
```
