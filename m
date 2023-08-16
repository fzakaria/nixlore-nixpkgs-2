From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peazip: init at 9.9.0
Date: Wed, 16 Aug 2023 18:12:57 +0000
Message-ID: <169447.rc1296272142@nixpkgs.nixlore.dev>
In-Reply-To: <169447.patch.b043af988c84@nixpkgs.nixlore.dev>
References: <169447@nixpkgs.nixlore.dev> <169447.patch.b043af988c84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169447#discussion_r1296272142
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/peazip/default.nix b/pkgs/tools/archivers/peazip/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +  pname = "peazip";
> +  version = "9.9.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "peazip";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-1UavigwVp/Gna2BOUECQrn/VQjov8wDw5EdPWX3mpvM=";

```suggestion
    hash = "sha256-1UavigwVp/Gna2BOUECQrn/VQjov8wDw5EdPWX3mpvM=";
```
