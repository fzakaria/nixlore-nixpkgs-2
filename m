From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] discourse: 2.7.5 -> 2.7.7, plugin updates and fixes
Date: Fri, 13 Aug 2021 15:22:56 +0000
Message-ID: <133611.rc688596615@nixpkgs.nixlore.dev>
In-Reply-To: <133611.patch.6fd5a40ccaf0@nixpkgs.nixlore.dev>
References: <133611@nixpkgs.nixlore.dev> <133611.patch.6fd5a40ccaf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133611#discussion_r688596615
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/discourse.nix b/nixos/tests/discourse.nix
> @@ -4,7 +4,7 @@
>  #  3. replying to that message via email.
>  
>  import ./make-test-python.nix (
> -  { pkgs, lib, ... }:
> +  { pkgs, lib, pkg ? pkgs.discourse, ... }:

```suggestion
  { pkgs, lib, package ? pkgs.discourse, ... }:
```
