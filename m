From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chia-plotter: init
Date: Sat, 31 Jul 2021 19:41:42 +0000
Message-ID: <132215.rc680401108@nixpkgs.nixlore.dev>
In-Reply-To: <132215.patch.a6581d356df2@nixpkgs.nixlore.dev>
References: <132215@nixpkgs.nixlore.dev> <132215.patch.a6581d356df2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132215#discussion_r680401108
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/chia-plotter/default.nix b/pkgs/applications/blockchains/chia-plotter/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    cp ./chia_plot $out/bin
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/madMAx43v3r/chia-plotter";
> +    description = "This is a new implementation of a chia plotter which is designed as a processing pipeline, similar to how GPUs work, only the \"cores\" are normal software CPU threads";

```suggestion
    description = "New implementation of a chia plotter which is designed as a processing pipeline";
```
