From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qrcodegen: init at 1.6.0
Date: Sat, 19 Dec 2020 14:12:41 +0000
Message-ID: <107199.rc546242742@nixpkgs.nixlore.dev>
In-Reply-To: <107199.patch.a3dd6cdb9b6f@nixpkgs.nixlore.dev>
References: <107199@nixpkgs.nixlore.dev> <107199.patch.a3dd6cdb9b6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107199#discussion_r546242742
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qrcodegen/default.nix b/pkgs/development/libraries/qrcodegen/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "nayuki";
> +    repo = "QR-Code-generator";
> +    rev = "v${version}";
> +    sha256 = "0iq9sv9na0vg996aqrxrjn9rrbiyy7sc9vslw945p3ky22pw3lql";
> +  };
> +
> +  meta = {

```suggestion
  meta = with stdenv.lib; {
```
