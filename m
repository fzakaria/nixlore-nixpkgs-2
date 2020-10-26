From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kube3d: 3.0.2 -> 3.1.0 -> 3.1.1 -> 3.1.2 -> 3.1.3 -> 3.1.4 -> 3.1.5
Date: Mon, 26 Oct 2020 09:46:15 +0000
Message-ID: <99725.rc511832470@nixpkgs.nixlore.dev>
In-Reply-To: <99725.patch.aaa2cf6b267c@nixpkgs.nixlore.dev>
References: <99725@nixpkgs.nixlore.dev> <99725.patch.aaa2cf6b267c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99725#discussion_r511832470
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kube3d/default.nix b/pkgs/applications/networking/cluster/kube3d/default.nix
> @@ -22,11 +22,13 @@ buildGoModule rec {
>    '';
>  
>    nativeBuildInputs = [ installShellFiles ];
> +
> +  # TODO: Move to enhanced installShellCompletion when in master: PR #83630

Isn't #83630 already merged?
