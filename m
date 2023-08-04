From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] argotlunar: init at 2.1.0
Date: Fri, 04 Aug 2023 19:27:35 +0000
Message-ID: <246251.rc1284776081@nixpkgs.nixlore.dev>
In-Reply-To: <246251.patch.357bb3159cf4@nixpkgs.nixlore.dev>
References: <246251@nixpkgs.nixlore.dev> <246251.patch.357bb3159cf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246251#discussion_r1284776081
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/argotlunar/default.nix b/pkgs/applications/audio/argotlunar/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "argotlunar";
> +  version = "2.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "mourednik";
> +    repo = "argotlunar";
> +    rev = "1527d5dd753a7af32600ac677337469bbf1d40cd";

Why not parameterize it, like

```suggestion
    rev = "V${version}";
```

?
