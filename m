From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nyan: init at 0.2.0
Date: Mon, 12 Dec 2022 02:05:48 +0000
Message-ID: <202714.rc1045350085@nixpkgs.nixlore.dev>
In-Reply-To: <202714.patch.00d09000d76b@nixpkgs.nixlore.dev>
References: <202714@nixpkgs.nixlore.dev> <202714.patch.00d09000d76b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202714#discussion_r1045350085
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nyan/default.nix b/pkgs/development/libraries/nyan/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +, clang_14
> +, cmake
> +, flex
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "nyan";
> +  version = "0.2.0";

https://github.com/SFTtech/nyan/tags
The most recent tag is 0.2, not 0.2.0

```suggestion
  version = "0.2";
```
