From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codeberg-cli: Init at 0.3.5
Date: Thu, 20 Jul 2023 19:10:03 +0000
Message-ID: <215987.rc1269861682@nixpkgs.nixlore.dev>
In-Reply-To: <215987.patch.b5daaeea906e@nixpkgs.nixlore.dev>
References: <215987@nixpkgs.nixlore.dev> <215987.patch.b5daaeea906e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215987#discussion_r1269861682
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/codeberg-cli/default.nix b/pkgs/applications/version-management/codeberg-cli/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "codeberg-cli";
> +  version = "0.3.5";
> +
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";
> +    owner = "RobWalt";
> +    repo = pname;

```suggestion
    repo = "codeberg-cli";
```
