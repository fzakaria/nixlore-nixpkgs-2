From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] depotdownloader: init at 2.4.1
Date: Sat, 05 Jun 2021 23:58:35 +0000
Message-ID: <125833.rc646050670@nixpkgs.nixlore.dev>
In-Reply-To: <125833.patch.b03b73c87988@nixpkgs.nixlore.dev>
References: <125833@nixpkgs.nixlore.dev> <125833.patch.b03b73c87988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125833#discussion_r646050670
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/depotdownloader/default.nix b/pkgs/tools/misc/depotdownloader/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +        inherit sha256;
> +    };
> +    deps = import ./deps.nix fetchNuGet;
> +in
> +stdenv.mkDerivation rec {
> +    pname = "depotdownloader";
> +    version = "2.4.1";
> +    src = fetchFromGitHub {

```suggestion
    version = "2.4.1";

    src = fetchFromGitHub {
```
