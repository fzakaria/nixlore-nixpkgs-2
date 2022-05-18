From: "muscaln" <muscaln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jira-cli-go: init at 0.3.0
Date: Wed, 18 May 2022 21:08:28 +0000
Message-ID: <173440.rc876381538@nixpkgs.nixlore.dev>
In-Reply-To: <173440.patch.bb49701db87b@nixpkgs.nixlore.dev>
References: <173440@nixpkgs.nixlore.dev> <173440.patch.bb49701db87b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173440#discussion_r876381538
X-GitHub-Login: muscaln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jira-cli-go/default.nix b/pkgs/development/tools/jira-cli-go/default.nix
> @@ -0,0 +1,43 @@
> +{ lib, buildGoModule, fetchFromGitHub, pkgs, installShellFiles }:

```suggestion
{ lib, buildGoModule, fetchFromGitHub, less, more, installShellFiles }:
```
