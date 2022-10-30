From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pop-launcher: init at 1.2.1
Date: Sun, 30 Oct 2022 22:08:20 +0000
Message-ID: <176303.rc1008934150@nixpkgs.nixlore.dev>
In-Reply-To: <176303.patch.b254f540ff26@nixpkgs.nixlore.dev>
References: <176303@nixpkgs.nixlore.dev> <176303.patch.b254f540ff26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176303#discussion_r1008934150
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pop-launcher/default.nix b/pkgs/applications/misc/pop-launcher/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "pop-launcher";
> +  version = "1.2.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "pop-os";
> +    repo = "launcher";
> +    rev = "${version}";

```suggestion
    rev = version;
```
