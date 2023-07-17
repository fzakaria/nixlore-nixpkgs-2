From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] smb3-foundry: init at 1.2
Date: Mon, 17 Jul 2023 20:53:14 +0000
Message-ID: <244023.rc1265892471@nixpkgs.nixlore.dev>
In-Reply-To: <244023.patch.9538a7b3681c@nixpkgs.nixlore.dev>
References: <244023@nixpkgs.nixlore.dev> <244023.patch.9538a7b3681c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244023#discussion_r1265892471
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/smb3-foundry/default.nix b/pkgs/applications/misc/smb3-foundry/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "smb3-foundry";
> +  version = "1.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "mchlnix";
> +    repo = "SMB3-Foundry";
> +    rev = "refs/tags/${version}";

```suggestion
    rev = "refs/tags/${finalAttrs.version}";
```
