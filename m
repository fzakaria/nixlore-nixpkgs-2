From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] coder: 0.12.5 -> 0.13.1
Date: Sat, 03 Dec 2022 09:53:02 +0000
Message-ID: <204244.rc1038757179@nixpkgs.nixlore.dev>
In-Reply-To: <204244.patch.4201556c090a@nixpkgs.nixlore.dev>
References: <204244@nixpkgs.nixlore.dev> <204244.patch.4201556c090a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204244#discussion_r1038757179
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/coder/default.nix b/pkgs/development/tools/coder/default.nix
> @@ -29,9 +29,9 @@ buildGoModule rec {
>    '';
>  
>    meta = with lib; {
> -    description = "Remote development environments on your infrastructure provisioned with Terraform";
> +    description = "Coder provisions software development environments via Terraform on Linux, macOS, Windows, X86, ARM, and of course, Kubernetes.";

this is the description provided by the upstream repo, however if you find yours works better for users, we do not want it to start with `pname`:
```suggestion
    description = "Provision software development environments via Terraform on Linux, macOS, Windows, X86, ARM, and of course, Kubernetes";
```
