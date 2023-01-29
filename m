From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustfilt: init at 0.2.1
Date: Sun, 29 Jan 2023 04:47:32 +0000
Message-ID: <213293.rc1089865948@nixpkgs.nixlore.dev>
In-Reply-To: <213293.patch.206eb29ca194@nixpkgs.nixlore.dev>
References: <213293@nixpkgs.nixlore.dev> <213293.patch.206eb29ca194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213293#discussion_r1089865948
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/rustfilt/default.nix b/pkgs/development/tools/rust/rustfilt/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "rustfilt";
> +  version = "0.2.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "luser";
> +    repo = pname;
> +    rev = "${version}";

```suggestion
    rev = version;
```
