From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deltachat-desktop: init at unstable-2021-08-04
Date: Wed, 04 Aug 2021 13:06:26 +0000
Message-ID: <130561.rc682596783@nixpkgs.nixlore.dev>
In-Reply-To: <130561.patch.4d9ddc3eebd3@nixpkgs.nixlore.dev>
References: <130561@nixpkgs.nixlore.dev> <130561.patch.4d9ddc3eebd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130561#discussion_r682596783
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdeltachat/default.nix b/pkgs/development/libraries/libdeltachat/default.nix
> @@ -38,6 +46,10 @@ stdenv.mkDerivation rec {
>    buildInputs = [
>      openssl
>      sqlite
> +  ] ++ lib.optional stdenv.isDarwin [

```suggestion
  ] ++ lib.optionals stdenv.isDarwin [
```
