From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpu_rec: init at unstable-2021-06-21
Date: Thu, 06 Apr 2023 02:44:01 +0000
Message-ID: <223942.rc1159229137@nixpkgs.nixlore.dev>
In-Reply-To: <223942.patch.22a8b59e462a@nixpkgs.nixlore.dev>
References: <223942@nixpkgs.nixlore.dev> <223942.patch.22a8b59e462a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223942#discussion_r1159229137
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cpu_rec/default.nix b/pkgs/tools/security/cpu_rec/default.nix
> @@ -0,0 +1,43 @@
> +{ lib, python3Packages, fetchFromGitHub }:
> +
> +python3Packages.buildPythonPackage rec {
> +  pname = "cpu_rec";
> +  version = "unstable-2021-06-21";

```suggestion
  version = "2021-06-21";
```
