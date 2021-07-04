From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Sun, 04 Jul 2021 06:43:07 +0000
Message-ID: <119719.rc663455751@nixpkgs.nixlore.dev>
In-Reply-To: <119719.patch.32e6d672bc70@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.patch.32e6d672bc70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r663455751
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/seafile-server/default.nix b/pkgs/servers/seafile-server/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  pname = "seafile-server";
> +  version = "8.0.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "haiwen";
> +    repo = "seafile-server";
> +    rev = "v${version}-server";
> +    sha256 = "0yki9y5p33xbznjpawmsfm52qa8njlnzmnfqnfsk07iz53m58dyx";

```suggestion
    sha256 = "sha256-OBv0oPLC2g6ApgD9lzj027nGHt7vOjlF88oeSmEPAdk=";
```
I'm getting a hash mismatch here
