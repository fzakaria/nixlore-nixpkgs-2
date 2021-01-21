From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] convco: init at 0.3.2
Date: Thu, 21 Jan 2021 18:41:06 +0000
Message-ID: <110375.rc562112907@nixpkgs.nixlore.dev>
In-Reply-To: <110375.patch.65ea0f1482dc@nixpkgs.nixlore.dev>
References: <110375@nixpkgs.nixlore.dev> <110375.patch.65ea0f1482dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110375#discussion_r562112907
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/convco/default.nix b/pkgs/development/tools/convco/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "convco";
> +  version = "v0.3.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "convco";
> +    repo = pname;
> +    rev = version;

```suggestion
    rev = "v${version}";
```
