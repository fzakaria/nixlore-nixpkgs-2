From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veikk-linux-driver: init at 2.0
Date: Sat, 05 Jun 2021 22:57:14 +0000
Message-ID: <125856.rc646045714@nixpkgs.nixlore.dev>
In-Reply-To: <125856.r676813412@nixpkgs.nixlore.dev>
References: <125856@nixpkgs.nixlore.dev> <125856.r676813412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125856#discussion_r646045714
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/veikk/driver/default.nix b/pkgs/os-specific/linux/veikk/driver/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "veikk-linux-driver";
> +  version = "v2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "jlam55555";
> +    repo = pname;
> +    rev = version;

```suggestion
  version = "2.0";

  src = fetchFromGitHub {
    owner = "jlam55555";
    repo = pname;
    rev = "v${version}";
```
