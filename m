From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libnitrokey: init at 3.8
Date: Sun, 26 Mar 2023 16:31:41 +0000
Message-ID: <223242.rc1148591325@nixpkgs.nixlore.dev>
In-Reply-To: <223242.patch.71d37d853579@nixpkgs.nixlore.dev>
References: <223242@nixpkgs.nixlore.dev> <223242.patch.71d37d853579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223242#discussion_r1148591325
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnitrokey/default.nix b/pkgs/development/libraries/libnitrokey/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "libnitrokey";
> +  version = "3.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "Nitrokey";
> +    repo = "libnitrokey";
> +    rev = "v${finalAttrs.version}";

```suggestion
    rev = "v${version}";
```
