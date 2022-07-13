From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boulder: 2022-06-21 -> 2022-07-05
Date: Wed, 13 Jul 2022 11:45:02 +0000
Message-ID: <181019.rc919980612@nixpkgs.nixlore.dev>
In-Reply-To: <181019.rc919966278@nixpkgs.nixlore.dev>
References: <181019@nixpkgs.nixlore.dev> <181019.rc919966278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181019#discussion_r919980612
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/boulder/default.nix b/pkgs/tools/admin/boulder/default.nix
> @@ -36,6 +45,11 @@ buildGoModule rec {
>    # There are no tests for cmd/boulder.
>    doCheck = false;
>  
> +  passthru.updateScript = gitUpdater {
> +    inherit pname version;
> +    rev-prefix = "release-";

[It](https://github.com/NixOS/nixpkgs/blob/d52d3d66b9dd2a207bc89a0bed66fdeca7ec1be3/pkgs/applications/networking/cluster/werf/default.nix#L61-L65) [does](https://github.com/NixOS/nixpkgs/pull/181337/files).
