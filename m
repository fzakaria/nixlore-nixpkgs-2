From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustdesk: init at 1.1.8
Date: Fri, 18 Feb 2022 22:54:41 +0000
Message-ID: <160782.rc810388099@nixpkgs.nixlore.dev>
In-Reply-To: <160782.patch.0686582d8c05@nixpkgs.nixlore.dev>
References: <160782@nixpkgs.nixlore.dev> <160782.patch.0686582d8c05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160782#discussion_r810388099
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libsciter/default.nix b/pkgs/development/libraries/libsciter/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +, fetchurl
> +, autoPatchelfHook
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "libsciter";
> +
> +  version = "4.4.8.23-bis";

Using `name` is depricated, you should only use `pname` and `version`:
```suggestion
  pname = "libsciter";
  version = "4.4.8.23-bis";
```
