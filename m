From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] herbe: init at 1.0.0
Date: Tue, 29 Dec 2020 19:41:05 +0000
Message-ID: <107892.rc549824761@nixpkgs.nixlore.dev>
In-Reply-To: <107892.patch.7b34fb70f730@nixpkgs.nixlore.dev>
References: <107892@nixpkgs.nixlore.dev> <107892.patch.7b34fb70f730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107892#discussion_r549824761
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/herbe/default.nix b/pkgs/applications/misc/herbe/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "herbe";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "dudik";
> +    repo = pname;
> +    rev = "${version}";

```suggestion
    rev = version;
```
