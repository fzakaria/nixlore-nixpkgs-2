From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbqn: 2022-11-27 -> 2023-02-01
Date: Sat, 18 Mar 2023 23:53:42 +0000
Message-ID: <221531.rc1141215869@nixpkgs.nixlore.dev>
In-Reply-To: <221531.patch.8ac2f7bba2a0@nixpkgs.nixlore.dev>
References: <221531@nixpkgs.nixlore.dev> <221531.patch.8ac2f7bba2a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221531#discussion_r1141215869
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bqn/cbqn/cbqn-bytecode.nix b/pkgs/development/interpreters/bqn/cbqn/cbqn-bytecode.nix
> @@ -0,0 +1,35 @@
> +{ lib
> +, fetchFromGitHub
> +, stdenvNoCC
> +}:
> +
> +stdenvNoCC.mkDerivation {
> +  pname = "cbqn-bytecode";
> +  version = "0.pre+date=2023-01-27";

```suggestion
  version = "unstable-2023-01-27";
```

Back to the origins.
