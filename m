From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-caller: init at 2.2.3
Date: Wed, 12 May 2021 11:50:24 +0000
Message-ID: <121471.rc630969289@nixpkgs.nixlore.dev>
In-Reply-To: <121471.patch.51ba5aa59048@nixpkgs.nixlore.dev>
References: <121471@nixpkgs.nixlore.dev> <121471.patch.51ba5aa59048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121471#discussion_r630969289
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/proton-caller/default.nix b/pkgs/misc/emulators/proton-caller/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "proton-caller";
> +  version = "2.2.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "caverym";
> +    repo = pname;
> +    rev = "${version}";

```suggestion
    rev = version;
```
