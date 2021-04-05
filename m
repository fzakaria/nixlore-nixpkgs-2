From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] krankerl: init at 0.13.0
Date: Mon, 05 Apr 2021 11:19:05 +0000
Message-ID: <118582.rc607040031@nixpkgs.nixlore.dev>
In-Reply-To: <118582.patch.35c0dd291aed@nixpkgs.nixlore.dev>
References: <118582@nixpkgs.nixlore.dev> <118582.patch.35c0dd291aed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118582#discussion_r607040031
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/krankerl/default.nix b/pkgs/development/tools/krankerl/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "krankerl";
> +  version = "v0.13.0";
> +
> +  src = fetchgit {
> +    url = "https://github.com/ChristophWurst/krankerl.git";
> +    rev = version;

```suggestion
    rev = "v${version}";
```
