From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chisel: init at 1.7.3
Date: Mon, 11 Jan 2021 06:24:22 +0000
Message-ID: <108931.rc554785414@nixpkgs.nixlore.dev>
In-Reply-To: <108931.patch.383e70518af8@nixpkgs.nixlore.dev>
References: <108931@nixpkgs.nixlore.dev> <108931.patch.383e70518af8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108931#discussion_r554785414
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/chisel/default.nix b/pkgs/tools/networking/chisel/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +
> +  vendorSha256 = "01wh8fn76jn8hnf7gj759k8dwqrr0p36xmsxfc8dayzinpl10fqv";
> +
> +  # tests require access to the network
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
See #108938
