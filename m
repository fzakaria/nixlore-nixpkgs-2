From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bashblog: init at unstable-2022-03-26
Date: Wed, 27 Apr 2022 21:31:26 +0000
Message-ID: <169636.rc860261153@nixpkgs.nixlore.dev>
In-Reply-To: <169636.rc855661762@nixpkgs.nixlore.dev>
References: <169636@nixpkgs.nixlore.dev> <169636.rc855661762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169636#discussion_r860261153
X-GitHub-Login: WolfangAukang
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

To be honest, I haven't seen this as a standard, or at least I haven't got issues with using the static method on PRs that I have submitted. But the main reason I use it is mostly in case there are changes in the repository name.
