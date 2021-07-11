From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ic-keysmith: init at 1.6.0
Date: Sun, 11 Jul 2021 16:34:03 +0000
Message-ID: <129894.rc667506067@nixpkgs.nixlore.dev>
In-Reply-To: <129894.patch.11863820b2c4@nixpkgs.nixlore.dev>
References: <129894@nixpkgs.nixlore.dev> <129894.patch.11863820b2c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129894#discussion_r667506067
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ic-keysmith/default.nix b/pkgs/tools/security/ic-keysmith/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  runVend = false;
> +
> +  meta = with lib; {
> +    description = "Hierarchical Deterministic Key Derivation for the Internet Computer";
> +    homepage = "https://github.com/dfinity/keysmith";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ imalison ];
> +    platforms = platforms.all;

```suggestion
```
buildGoModule defaults to a subset of unix.
