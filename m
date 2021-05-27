From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plocate: init at 1.1.7
Date: Thu, 27 May 2021 02:34:57 +0000
Message-ID: <124259.rc640246457@nixpkgs.nixlore.dev>
In-Reply-To: <124259.patch.6655bcb53ad8@nixpkgs.nixlore.dev>
References: <124259@nixpkgs.nixlore.dev> <124259.patch.6655bcb53ad8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124259#discussion_r640246457
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/plocate/default.nix b/pkgs/tools/misc/plocate/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "plocate";
> +  version = "1.1.7";
> +
> +  src = fetchgit {
> +    url = "http://git.sesse.net/plocate";

```suggestion
    url = "https://git.sesse.net/plocate";
```
