From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bin-paste: init at 2.0.0
Date: Sun, 27 Mar 2022 13:00:55 +0000
Message-ID: <165488.rc835904252@nixpkgs.nixlore.dev>
In-Reply-To: <165488.r922448940@nixpkgs.nixlore.dev>
References: <165488@nixpkgs.nixlore.dev> <165488.r922448940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165488#discussion_r835904252
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/bin/default.nix b/pkgs/servers/bin/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "bin";
> +  version = "2.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "w4";
> +    repo = "bin";
> +    rev = "057ed640ee503469fe4c3b0c164aa1b1bffc6cc6";

```suggestion
    rev = "v${version}";
```
