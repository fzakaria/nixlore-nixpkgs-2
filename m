From: "ghuntley" <ghuntley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] coder: 0.12.5 -> 0.13.1
Date: Sat, 03 Dec 2022 07:23:04 +0000
Message-ID: <204244.rc1038743292@nixpkgs.nixlore.dev>
In-Reply-To: <204244.patch.4201556c090a@nixpkgs.nixlore.dev>
References: <204244@nixpkgs.nixlore.dev> <204244.patch.4201556c090a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204244#discussion_r1038743292
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/coder/default.nix b/pkgs/development/tools/coder/default.nix
> @@ -32,6 +32,6 @@ buildGoModule rec {
>      description = "Remote development environments on your infrastructure provisioned with Terraform";

```suggestion
    description = "Coder provisions software development environments via Terraform on Linux, macOS, Windows, X86, ARM, and of course, Kubernetes.";
```
