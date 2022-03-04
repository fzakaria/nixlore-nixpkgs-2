From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-randr: init at 0.1.1
Date: Fri, 04 Mar 2022 10:55:33 +0000
Message-ID: <162468.rc819470253@nixpkgs.nixlore.dev>
In-Reply-To: <162468.patch.387905aa1436@nixpkgs.nixlore.dev>
References: <162468@nixpkgs.nixlore.dev> <162468.patch.387905aa1436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162468#discussion_r819470253
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/gnome-randr/default.nix b/pkgs/tools/wayland/gnome-randr/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +rustPlatform.buildRustPackage {
> +  pname = "gnome-randr";
> +  version = "0.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "maxwellainatchi";
> +    repo = "gnome-randr-rust";
> +    rev = "653e180dcaa7aa622a2c825190e0135ee7922865";

```suggestion
    # https://github.com/maxwellainatchi/gnome-randr-rust/issues/15
    rev = "653e180dcaa7aa622a2c825190e0135ee7922865";
```
