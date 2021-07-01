From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seafile-shared: 8.0.1 -> 8.0.3, seafile-client: 8.0.1 -> 8.0.3
Date: Thu, 01 Jul 2021 08:52:08 +0000
Message-ID: <128776.rc662106221@nixpkgs.nixlore.dev>
In-Reply-To: <128776.rc661880789@nixpkgs.nixlore.dev>
References: <128776@nixpkgs.nixlore.dev> <128776.rc661880789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128776#discussion_r662106221
X-GitHub-Login: eduardosm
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

Done
