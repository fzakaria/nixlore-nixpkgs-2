From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloodhound: init at 4.3.1
Date: Mon, 10 Jul 2023 15:04:20 +0000
Message-ID: <242534.rc1258406765@nixpkgs.nixlore.dev>
In-Reply-To: <242534.patch.edc88c9d01b3@nixpkgs.nixlore.dev>
References: <242534@nixpkgs.nixlore.dev> <242534.patch.edc88c9d01b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242534#discussion_r1258406765
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bloodhound/default.nix b/pkgs/applications/misc/bloodhound/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "bloodhound";
> +  version = "4.3.1";
> +
> +  src = fetchurl {
> +    url = "https://github.com/BloodHoundAD/BloodHound/releases/download/v${version}/BloodHound-linux-x64.zip";
> +    sha256 = "sha256-OtQNrbPGAw5WoDeli6+REcx9ajor0CeF89L7Gg44aB0=";

```suggestion
    hash = "sha256-OtQNrbPGAw5WoDeli6+REcx9ajor0CeF89L7Gg44aB0=";
```
