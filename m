From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sumneko-lua-language-server: init at 1.11.2
Date: Sun, 10 Jan 2021 19:31:55 +0000
Message-ID: <108093.rc554612006@nixpkgs.nixlore.dev>
In-Reply-To: <108093.patch.a57ba9ea13c2@nixpkgs.nixlore.dev>
References: <108093@nixpkgs.nixlore.dev> <108093.patch.a57ba9ea13c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108093#discussion_r554612006
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sumneko-lua-language-server/default.nix b/pkgs/development/tools/sumneko-lua-language-server/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "sumneko-lua-language-server";
> +  version = "1.10.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "sumneko";
> +    repo = "lua-language-server";
> +    rev = "${version}";

```suggestion
    rev = version;
```
