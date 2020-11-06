From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cerebral-debugger: init at 3.1.0
Date: Fri, 06 Nov 2020 17:38:34 +0000
Message-ID: <103027.rc518903378@nixpkgs.nixlore.dev>
In-Reply-To: <103027.patch.4e2edcd72800@nixpkgs.nixlore.dev>
References: <103027@nixpkgs.nixlore.dev> <103027.patch.4e2edcd72800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103027#discussion_r518903378
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cerebral-debugger/default.nix b/pkgs/development/cerebral-debugger/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +in
> +stdenv.mkDerivation rec {
> +
> +  pname = "cerebral-debugger";
> +  version = "3.1.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/cerebral/cerebral-debugger/releases/download/v3.1.0/cerebral-debugger-3.1.0.tar.gz";

```suggestion
    url = "https://github.com/cerebral/cerebral-debugger/releases/download/v${version}/cerebral-debugger-${version}.tar.gz";
```
