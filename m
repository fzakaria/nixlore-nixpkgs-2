From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snooze: init at 0.4
Date: Wed, 02 Sep 2020 17:56:35 +0000
Message-ID: <96698.rc482260063@nixpkgs.nixlore.dev>
In-Reply-To: <96698.patch.35943384eaf4@nixpkgs.nixlore.dev>
References: <96698@nixpkgs.nixlore.dev> <96698.patch.35943384eaf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96698#discussion_r482260063
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/snooze/default.nix b/pkgs/tools/system/snooze/default.nix
> @@ -0,0 +1,20 @@
> +{ stdenv, fetchFromGitHub }:
> +stdenv.mkDerivation rec {
> +  pname = "snooze";
> +  version = "0.4";
> +  src = fetchFromGitHub {
> +    owner = "leahneukirchen";
> +    repo = "snooze";
> +    rev = "v0.4";

```suggestion
    rev = "v${version}";
```
