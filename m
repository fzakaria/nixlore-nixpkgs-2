From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ydotool: 0.1.8 -> 2021-01-20
Date: Sat, 03 Apr 2021 00:00:59 +0000
Message-ID: <118364.rc606516286@nixpkgs.nixlore.dev>
In-Reply-To: <118364.patch.93f9883a054b@nixpkgs.nixlore.dev>
References: <118364@nixpkgs.nixlore.dev> <118364.patch.93f9883a054b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118364#discussion_r606516286
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/iodash/default.nix b/pkgs/development/libraries/iodash/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "iodash";
> +  inherit version src;
> +
> +  nativeBuildInputs = [ cmake pkg-config ];
> +
> +  meta = with lib; {
> +    inherit (src.meta) homepage;

```suggestion
    homepage = "https://github.com/YukiWorkshop/IODash";
```

otherwise I can't click on the page in the source code which is annoying.
