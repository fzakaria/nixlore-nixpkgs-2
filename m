From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ite-backlight: init at v1.1
Date: Sat, 11 Sep 2021 12:31:52 +0000
Message-ID: <137129.rc706607711@nixpkgs.nixlore.dev>
In-Reply-To: <137129.patch.1f9733a07780@nixpkgs.nixlore.dev>
References: <137129@nixpkgs.nixlore.dev> <137129.patch.1f9733a07780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137129#discussion_r706607711
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/ite-backlight/default.nix b/pkgs/misc/ite-backlight/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "ite-backlight";
> +  version = "v1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "hexagonal-sun";
> +    repo = pname;
> +    rev = version;

```suggestion
  version = "1.1";

  src = fetchFromGitHub {
    owner = "hexagonal-sun";
    repo = pname;
    rev = "v${version}";
```
