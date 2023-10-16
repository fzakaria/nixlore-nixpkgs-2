From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] passwdqc: init at 2.0.3
Date: Mon, 16 Oct 2023 14:55:50 +0000
Message-ID: <260903.rc1360799365@nixpkgs.nixlore.dev>
In-Reply-To: <260903.patch.7d002329524f@nixpkgs.nixlore.dev>
References: <260903@nixpkgs.nixlore.dev> <260903.patch.7d002329524f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260903#discussion_r1360799365
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/passwdqc/package.nix b/pkgs/by-name/pa/passwdqc/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  version = "2.0.3";
> +
> +  src = fetchzip {
> +    url = "https://www.openwall.com/passwdqc/passwdqc-${version}.tar.gz";
> +    hash = "sha256-EgPeccqS+DDDMBVMc4bd70EMnXFuyglftxuqoaYHwNY=";
> +  };
> +
> +  propagatedBuildInputs = [

I believe these are supposed to just be normal `buildInputs`

```suggestion
  buildInputs = [
```
