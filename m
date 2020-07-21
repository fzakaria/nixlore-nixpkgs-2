From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add package mockbob
Date: Tue, 21 Jul 2020 05:26:17 +0000
Message-ID: <93563.rc457844455@nixpkgs.nixlore.dev>
In-Reply-To: <93563.patch.99d05def231e@nixpkgs.nixlore.dev>
References: <93563@nixpkgs.nixlore.dev> <93563.patch.99d05def231e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93563#discussion_r457844455
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mockbob/default.nix b/pkgs/applications/misc/mockbob/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  name = "mockbob-${version}";
> +  version = "2.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "j-brn";
> +    repo = "mockbob";
> +    rev = "${version}";

```suggestion
    rev = version;
```
