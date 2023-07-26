From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nitrokey-app2: init at 2.1.2
Date: Wed, 26 Jul 2023 12:45:14 +0000
Message-ID: <243049.rc1274904396@nixpkgs.nixlore.dev>
In-Reply-To: <243049.patch.246013fb2537@nixpkgs.nixlore.dev>
References: <243049@nixpkgs.nixlore.dev> <243049.patch.246013fb2537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243049#discussion_r1274904396
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/nitrokey-app2/default.nix b/pkgs/tools/security/nitrokey-app2/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "nitrokey-app2";
> +  version = "2.1.2";
> +  format = "flit";
> +
> +  src = fetchFromGitHub {
> +    owner = "Nitrokey";
> +    repo = pname;

```suggestion
    repo = "nitrokey-app2";
```
