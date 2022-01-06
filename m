From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker_20_10: 20.10.9 -> 20.10.12
Date: Thu, 06 Jan 2022 16:11:46 +0000
Message-ID: <153730.rc779664033@nixpkgs.nixlore.dev>
In-Reply-To: <153730.patch.18d0fe9b6966@nixpkgs.nixlore.dev>
References: <153730@nixpkgs.nixlore.dev> <153730.patch.18d0fe9b6966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153730#discussion_r779664033
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
> @@ -233,19 +233,19 @@ rec {
> [...]
> -    runcRev = "v1.0.2"; # v1.0.2
> +    runcRev = "v1.0.2";
>      runcSha256 = "1bpckghjah0rczciw1a1ab8z718lb2d3k4mjm4zb45lpm3njmrcp";
> -    containerdRev = "v1.4.11"; # v1.4.11
> -    containerdSha256 = "02slv4gc2blxnmv0p8pkm139vjn6ihjblmn8ps2k1afbbyps0ilr";
> +    containerdRev = "v1.4.12";
> +    containerdSha256 = "sha256-g30kshXyGVew5tVaXFAOQUOYvvo0JBqIj1YaC5nTiS8=";
>      tiniRev = "v0.19.0"; # v0.19.0

Should have finished the comment cleanup :grinning:
