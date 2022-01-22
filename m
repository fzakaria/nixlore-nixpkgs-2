From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: 0.24.0 -> 0.24.1
Date: Sat, 22 Jan 2022 02:49:06 +0000
Message-ID: <155523.rc790093988@nixpkgs.nixlore.dev>
In-Reply-To: <155523.patch.7f881b8c63d1@nixpkgs.nixlore.dev>
References: <155523@nixpkgs.nixlore.dev> <155523.patch.7f881b8c63d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155523#discussion_r790093988
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/p11-kit/default.nix b/pkgs/development/libraries/p11-kit/default.nix
> @@ -61,6 +92,10 @@ stdenv.mkDerivation rec {
>        PKCS#11 modules in such a way that they're discoverable.
>      '';
>      homepage = "https://p11-glue.github.io/p11-glue/p11-kit.html";
> +    changelog = [
> +      "https://raw.githubusercontent.com/p11-glue/p11-kit/${version}/NEWS"

This link is hopefully more stable:

```suggestion
      "https://github.com/p11-glue/p11-kit/raw/${version}/NEWS"
```
