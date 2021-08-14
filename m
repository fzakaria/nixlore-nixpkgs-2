From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linode-cli: 5.5.2 -> 5.6.0
Date: Sat, 14 Aug 2021 23:07:22 +0000
Message-ID: <133859.rc689002275@nixpkgs.nixlore.dev>
In-Reply-To: <133859.rc689002001@nixpkgs.nixlore.dev>
References: <133859@nixpkgs.nixlore.dev> <133859.rc689002001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133859#discussion_r689002275
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/linode-cli/default.nix b/pkgs/tools/virtualization/linode-cli/default.nix
> @@ -12,17 +12,17 @@
> [...]
>  
>  buildPythonApplication rec {
>    pname = "linode-cli";
> -  version = "5.5.2";
> +  version = "5.6.0";
>  
>    src = fetchFromGitHub {
>      owner = "linode";

@SuperSandro2000 the hash did not change. What changed was the spec file. Meaning, application is same, spec file is different.
