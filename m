From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gsasl: 1.10.0 -> 2.0.1
Date: Tue, 23 Aug 2022 10:20:19 +0000
Message-ID: <186893.rc952429085@nixpkgs.nixlore.dev>
In-Reply-To: <186893.patch.00ed8857e201@nixpkgs.nixlore.dev>
References: <186893@nixpkgs.nixlore.dev> <186893.patch.00ed8857e201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186893#discussion_r952429085
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vmime/default.nix b/pkgs/development/libraries/vmime/default.nix
> @@ -6,12 +6,14 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "vmime";
> -  version = "0.9.2";
> +  # XXX: using unstable rev for now to comply with the removal of
> +  # deprecated symbols in the latest release of gsasl
> +  version = "0.9.2.unstable-2022-03-26";

```suggestion
  version = "unstable-2022-03-26";
```
