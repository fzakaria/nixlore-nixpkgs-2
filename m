From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Treewide: fix wrong declaration of Apache License 2.0
Date: Sun, 02 Jan 2022 14:45:32 +0000
Message-ID: <153217.rc777219189@nixpkgs.nixlore.dev>
In-Reply-To: <153217.patch.658d3e9af8de@nixpkgs.nixlore.dev>
References: <153217@nixpkgs.nixlore.dev> <153217.patch.658d3e9af8de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153217#discussion_r777219189
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-s3.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-s3.nix
> @@ -31,7 +31,7 @@ buildGoModule rec {
>    meta = with lib; {
>      description = "A Helm plugin that shows a diff";
>      inherit (src.meta) homepage;
> -    license = licenses.apsl20;
> +    license = licenses.mit;

This one is actually neither apsl20 nor asl20
See https://github.com/hypnoglow/helm-s3/blob/v0.10.0/LICENSE
