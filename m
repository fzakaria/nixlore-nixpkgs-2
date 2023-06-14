From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pfetch-rs: init at 2.7.0
Date: Wed, 14 Jun 2023 20:47:23 +0000
Message-ID: <237819.rc1230151579@nixpkgs.nixlore.dev>
In-Reply-To: <237819.patch.4424f3c9a03d@nixpkgs.nixlore.dev>
References: <237819@nixpkgs.nixlore.dev> <237819.patch.4424f3c9a03d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237819#discussion_r1230151579
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pfetch-rs/default.nix b/pkgs/tools/misc/pfetch-rs/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "pfetch";
> +  version = "2.7.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Gobidev";
> +    repo = "pfetch-rs";

```suggestion
    repo = pname;
```
