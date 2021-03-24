From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flawfinder: init at 2.0.15
Date: Wed, 24 Mar 2021 15:42:06 +0000
Message-ID: <117417.rc600606701@nixpkgs.nixlore.dev>
In-Reply-To: <117417.patch.6ab5277729d0@nixpkgs.nixlore.dev>
References: <117417@nixpkgs.nixlore.dev> <117417.patch.6ab5277729d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117417#discussion_r600606701
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/flawfinder/default.nix b/pkgs/development/tools/flawfinder/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    cp ${pname} $out/bin
> +    installManPage flawfinder.1
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Tool to examines C/C++ source code for security flaws";
> +    homepage = "http://dwheeler.com/flawfinder/";

```suggestion
    homepage = "https://dwheeler.com/flawfinder/";
```
