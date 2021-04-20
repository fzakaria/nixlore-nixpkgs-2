From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xplr: init at 0.5.4
Date: Tue, 20 Apr 2021 21:56:28 +0000
Message-ID: <119976.rc617059865@nixpkgs.nixlore.dev>
In-Reply-To: <119976.patch.314da8ce3d23@nixpkgs.nixlore.dev>
References: <119976@nixpkgs.nixlore.dev> <119976.patch.314da8ce3d23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119976#discussion_r617059865
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/xplr/default.nix b/pkgs/applications/misc/xplr/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  name = "xplr";
> +  version = "v0.5.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "sayanarijit";
> +    repo = name;
> +    rev = version;

```suggestion
  version = "0.5.3";

  src = fetchFromGitHub {
    owner = "sayanarijit";
    repo = name;
    rev = "v${version}";
```
