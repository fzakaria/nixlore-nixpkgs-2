From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarGen: init at 0.23.4
Date: Wed, 21 Apr 2021 00:39:04 +0000
Message-ID: <119998.rc617124448@nixpkgs.nixlore.dev>
In-Reply-To: <119998.patch.28a7f5896961@nixpkgs.nixlore.dev>
References: <119998@nixpkgs.nixlore.dev> <119998.patch.28a7f5896961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119998#discussion_r617124448
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/yarGen/default.nix b/pkgs/tools/security/yarGen/default.nix
> @@ -0,0 +1,40 @@
> +{ lib
> +, python3
> +, fetchFromGitHub
> +}:
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "yarGen";
> +  version = "0.23.4";

```suggestion
  version = "0.23.4";
  format = "other";
```
