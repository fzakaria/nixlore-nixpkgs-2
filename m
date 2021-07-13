From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {re3,reVC,reLCS}: init at unstable-2021-09-03
Date: Tue, 13 Jul 2021 20:44:02 +0000
Message-ID: <130089.rc669096741@nixpkgs.nixlore.dev>
In-Reply-To: <130089.patch.894098bb213c@nixpkgs.nixlore.dev>
References: <130089@nixpkgs.nixlore.dev> <130089.patch.894098bb213c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130089#discussion_r669096741
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librw/default.nix b/pkgs/development/libraries/librw/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +, glfw
> +, cmake
> +, withTools ? false
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "librw";
> +  version = "09-07-2021";

```suggestion
  version = "unstable-09-07-2021";
```
