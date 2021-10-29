From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arkade: init at 0.8.9
Date: Fri, 29 Oct 2021 14:32:53 +0000
Message-ID: <143664.rc739286630@nixpkgs.nixlore.dev>
In-Reply-To: <143664.patch.691aa5825201@nixpkgs.nixlore.dev>
References: <143664@nixpkgs.nixlore.dev> <143664.patch.691aa5825201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143664#discussion_r739286630
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/arkade/default.nix b/pkgs/applications/networking/cluster/arkade/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +, kubectl
> +}:
> +
> +buildGoModule rec {
> +  pname = "arkade";
> +  # When updating version change rev.
> +  version = "0.8.8";
> +  rev = "10f4f5e0b2f5012b85a7a2b4b45a0aecdb4d8ea6";

Or we make our lives easier and just hardcode the rev to something like ``ref/tags/${version}``.
