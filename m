From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seafile-shared: 8.0.1 -> 8.0.3, seafile-client: 8.0.1 -> 8.0.3
Date: Wed, 30 Jun 2021 23:50:09 +0000
Message-ID: <128776.rc661880789@nixpkgs.nixlore.dev>
In-Reply-To: <128776.patch.004d1683b883@nixpkgs.nixlore.dev>
References: <128776@nixpkgs.nixlore.dev> <128776.patch.004d1683b883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128776#discussion_r661880789
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/seafile-client/default.nix b/pkgs/applications/networking/seafile-client/default.nix
> @@ -4,24 +4,15 @@
> [...]
> -    sha256 = "2vV+6ZXjVg81JVLfWeD0UK+RdmpBxBU2Ozx790WFSyw=";
> +    rev = "v${version}";
> +    sha256 = "lhdKbR19ScNeezICf7vwZaeJikPjwbqrz42bo4lhxJs=";
>    };
>  
> -  patches = [
> -    # Fix compilation failure with "error: template with C linkage", fixes #122505
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
