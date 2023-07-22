From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alire: init at 1.2.2
Date: Sat, 22 Jul 2023 17:00:52 +0000
Message-ID: <244743.rc1271320417@nixpkgs.nixlore.dev>
In-Reply-To: <244743.patch.aed9b5f4eebc@nixpkgs.nixlore.dev>
References: <244743@nixpkgs.nixlore.dev> <244743.patch.aed9b5f4eebc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244743#discussion_r1271320417
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/alire/default.nix b/pkgs/development/tools/build-managers/alire/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  pname = "alire";
> +  version = "1.2.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "alire-project";
> +    repo = "alire";
> +    rev = "v${finalAttrs.version}";
> +    sha256 = "sha256-rwNiSXOIIQR1I8wwp1ROVOfEChT6SCa5c6XnTRqekDc=";

```suggestion
    hash = "sha256-rwNiSXOIIQR1I8wwp1ROVOfEChT6SCa5c6XnTRqekDc=";
```
