From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shhgit: init at 0.4-7e55062
Date: Tue, 16 Feb 2021 18:12:56 +0000
Message-ID: <113284.rc577034321@nixpkgs.nixlore.dev>
In-Reply-To: <113284.patch.b8b11232670c@nixpkgs.nixlore.dev>
References: <113284@nixpkgs.nixlore.dev> <113284.patch.b8b11232670c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113284#discussion_r577034321
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/shhgit/default.nix b/pkgs/tools/security/shhgit/default.nix
> @@ -0,0 +1,26 @@
> +{ lib
> +, buildGoModule
> +, fetchFromGitHub
> +}:
> +
> +buildGoModule rec {
> +  pname = "shhgit";

```suggestion
  pname = "shhgit-unstable";
```
Since you're grabbing a revision.
