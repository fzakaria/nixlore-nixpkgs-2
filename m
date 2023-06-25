From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vrc-get: init at 1.1.1
Date: Sun, 25 Jun 2023 20:18:26 +0000
Message-ID: <234279.rc1241280360@nixpkgs.nixlore.dev>
In-Reply-To: <234279.patch.d76872fefd67@nixpkgs.nixlore.dev>
References: <234279@nixpkgs.nixlore.dev> <234279.patch.d76872fefd67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234279#discussion_r1241280360
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/vrc-get/default.nix b/pkgs/tools/misc/vrc-get/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "vrc-get";
> +  version = "v1.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "anatawa12";
> +    repo = pname;
> +    rev = version;

```suggestion
    rev = "v${version}";
```
