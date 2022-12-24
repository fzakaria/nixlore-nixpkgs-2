From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mir: init at 2.11.0
Date: Sat, 24 Dec 2022 22:47:27 +0000
Message-ID: <207534.rc1056879608@nixpkgs.nixlore.dev>
In-Reply-To: <207534.patch.7664296eed31@nixpkgs.nixlore.dev>
References: <207534@nixpkgs.nixlore.dev> <207534.patch.7664296eed31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207534#discussion_r1056879608
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/eglexternalplatform/default.nix b/pkgs/development/libraries/eglexternalplatform/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "eglexternalplatform";
> +  version = "1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "Nvidia";
> +    repo = "eglexternalplatform";
> +    rev = "7c8f8e2218e46b1a4aa9538520919747f1184d86";

```suggestion
    rev = version;
```
