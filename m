From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passerine: init at 0.9.2
Date: Tue, 01 Jun 2021 16:30:05 +0000
Message-ID: <119054.rc643266414@nixpkgs.nixlore.dev>
In-Reply-To: <119054.patch.766e933d9c77@nixpkgs.nixlore.dev>
References: <119054@nixpkgs.nixlore.dev> <119054.patch.766e933d9c77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119054#discussion_r643266414
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/passerine/default.nix b/pkgs/development/compilers/passerine/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "vrtbl";
> +    repo = "passerine";
> +    rev = "v${version}";
> +    sha256 = "1rsyc7197pzvyvrfmh8izlx8xbxil24xc7ck4xnka3d2f00cd4dd";
> +  };
> +
> +  cargoSha256 = "sha256-8WiiDLIJ/abXELF8S+4s+BPA/Lr/rpKmC1NWPCLzQWA=";

```suggestion
  cargoSha256 = "00q553dvcsr08nviwfz2ib1wx94irji1cgp9rj37qmi4ahfigpwy";
```
