From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] system76-power: init at 1.1.16
Date: Sat, 12 Jun 2021 19:39:04 +0000
Message-ID: <126656.rc650428555@nixpkgs.nixlore.dev>
In-Reply-To: <126656.patch.04d20258ea89@nixpkgs.nixlore.dev>
References: <126656@nixpkgs.nixlore.dev> <126656.patch.04d20258ea89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126656#discussion_r650428555
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/system76-power/default.nix b/pkgs/os-specific/linux/system76-power/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  pname = "system76-power";
> +  version = version;
> +
> +  src = fetchFromGitHub {
> +    owner = "pop-os";
> +    repo = "system76-power";
> +    rev = version;
> +    sha256 = sha256;

```suggestion
rustPlatform.buildRustPackage rec {
  pname = "system76-power";
  version = "1.1.16";

  src = fetchFromGitHub {
    owner = "pop-os";
    repo = "system76-power";
    rev = version;
    sha256 = "sha256-OtrhvUkNNgg6KlrqjwiBKL4zuQZBWevb0xgtSlEW2rQ=";
```
