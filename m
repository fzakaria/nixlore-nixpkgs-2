From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kube3d: 3.0.2 -> 3.1.0 -> 3.1.1 -> 3.1.2 -> 3.1.3 -> 3.1.4 -> 3.1.5
Date: Mon, 26 Oct 2020 09:49:04 +0000
Message-ID: <99725.rc511834248@nixpkgs.nixlore.dev>
In-Reply-To: <99725.rc511832470@nixpkgs.nixlore.dev>
References: <99725@nixpkgs.nixlore.dev> <99725.rc511832470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99725#discussion_r511834248
X-GitHub-Login: 06kellyjac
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

It's not in master yet
![image](https://user-images.githubusercontent.com/9866621/97157780-76181d80-1770-11eb-91dd-4865c713e065.png)
