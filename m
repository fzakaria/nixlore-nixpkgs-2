From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prometheus-cpp: 0.9.0 -> 1.0.0
Date: Mon, 14 Mar 2022 19:08:58 +0000
Message-ID: <163695.rc826291594@nixpkgs.nixlore.dev>
In-Reply-To: <163695.patch.af7cb945a67b@nixpkgs.nixlore.dev>
References: <163695@nixpkgs.nixlore.dev> <163695.patch.af7cb945a67b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163695#discussion_r826291594
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/civetweb/default.nix b/pkgs/development/libraries/civetweb/default.nix
> @@ -10,36 +12,31 @@ stdenv.mkDerivation rec {
>      owner = pname;
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-Qh6BGPk7a01YzCeX42+Og9M+fjXRs7kzNUCyT4mYab4=";
> +    sha256 = "Qh6BGPk7a01YzCeX42+Og9M+fjXRs7kzNUCyT4mYab4=";

```suggestion
    sha256 = "sha256-Qh6BGPk7a01YzCeX42+Og9M+fjXRs7kzNUCyT4mYab4=";
```
or
```suggestion
    hash = "sha256-Qh6BGPk7a01YzCeX42+Og9M+fjXRs7kzNUCyT4mYab4=";
```
