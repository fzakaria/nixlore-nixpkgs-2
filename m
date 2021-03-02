From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] catatonit: init at 0.1.5, fix podman --init
Date: Tue, 02 Mar 2021 16:24:54 +0000
Message-ID: <114821.rc585712216@nixpkgs.nixlore.dev>
In-Reply-To: <114821.patch.5a251359a84f@nixpkgs.nixlore.dev>
References: <114821@nixpkgs.nixlore.dev> <114821.patch.5a251359a84f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114821#discussion_r585712216
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/catatonit/default.nix b/pkgs/applications/virtualization/catatonit/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  version = "0.1.5";
> +  pname = "catatonit";
> +
> +  src = fetchFromGitHub {
> +    owner = "openSUSE";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-ciJ1MI7jr5P2PgxIykQ+BiwNUO8lQHGt0+U8CNbc5bI=";

```suggestion
    sha256 = "ciJ1MI7jr5P2PgxIykQ+BiwNUO8lQHGt0+U8CNbc5bI=";
```
