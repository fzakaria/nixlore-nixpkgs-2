From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] myxer: init at 1.2.0
Date: Thu, 08 Apr 2021 19:47:28 +0000
Message-ID: <118839.rc610046145@nixpkgs.nixlore.dev>
In-Reply-To: <118839.patch.1fb8b3c64eb4@nixpkgs.nixlore.dev>
References: <118839@nixpkgs.nixlore.dev> <118839.patch.1fb8b3c64eb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118839#discussion_r610046145
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/myxer/default.nix b/pkgs/applications/audio/myxer/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "myxer";
> +  version = "1.1.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "Aurailus";
> +    repo = pname;
> +    rev = "${version}";

```suggestion
    rev = version;
```
