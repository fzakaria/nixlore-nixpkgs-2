From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bashblog: init at unstable-2022-03-26
Date: Fri, 22 Apr 2022 11:37:28 +0000
Message-ID: <169636.rc856144762@nixpkgs.nixlore.dev>
In-Reply-To: <169636.rc855661762@nixpkgs.nixlore.dev>
References: <169636@nixpkgs.nixlore.dev> <169636.rc855661762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169636#discussion_r856144762
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/bashblog/default.nix b/pkgs/tools/text/bashblog/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "bashblog";
> +  version = "unstable-2022-03-26";
> +
> +  src = fetchFromGitHub {
> +    owner = "cfenollosa";
> +    repo = "bashblog";

Why? Using `pname` is a standard across the repository where the pname and repo name match.
