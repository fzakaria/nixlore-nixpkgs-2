From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-pw: init at 2.6.0
Date: Thu, 08 Jun 2023 06:19:18 +0000
Message-ID: <235918.rc1222507648@nixpkgs.nixlore.dev>
In-Reply-To: <235918@nixpkgs.nixlore.dev>
References: <235918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235918#discussion_r1222507648
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-pw/default.nix b/pkgs/applications/version-management/git-pw/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +, git
> +, python3
> +, fetchFromGitHub
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "git-pw";
> +  version = "2.5.0";

```suggestion
  version = "2.5.0";
  format = "setuptools";
```
