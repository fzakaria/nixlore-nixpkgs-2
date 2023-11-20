From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] chia: 1.7.0 -> 2.0.1
Date: Mon, 20 Nov 2023 15:01:12 +0000
Message-ID: <252913.rc1399330403@nixpkgs.nixlore.dev>
In-Reply-To: <252913.patch.154adf34b2b9@nixpkgs.nixlore.dev>
References: <252913@nixpkgs.nixlore.dev> <252913.patch.154adf34b2b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252913#discussion_r1399330403
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chia-rs/default.nix b/pkgs/development/python-modules/chia-rs/default.nix
> @@ -39,8 +39,9 @@ buildPythonPackage rec {
>      touch wheel/Cargo.lock
>    '';
>  
> -  nativeCheckInputs = [
> +  checkInputs = [

```suggestion
  nativeCheckInputs = [
```
