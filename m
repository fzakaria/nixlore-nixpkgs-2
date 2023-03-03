From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-stack: init at 0.10.12
Date: Fri, 03 Mar 2023 14:41:05 +0000
Message-ID: <218928.rc1124549045@nixpkgs.nixlore.dev>
In-Reply-To: <218928.patch.4389e5f7237d@nixpkgs.nixlore.dev>
References: <218928@nixpkgs.nixlore.dev> <218928.patch.4389e5f7237d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218928#discussion_r1124549045
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-stack/default.nix b/pkgs/applications/version-management/git-stack/default.nix
> @@ -0,0 +1,40 @@
> +{ lib
> +, rustPlatform
> +, fetchFromGitHub
> +, stdenv
> +, Security
> +, testers
> +, git-stack
> +}:

```suggestion
}:

```
