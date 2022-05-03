From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bashblog: init at unstable-2022-03-26
Date: Tue, 03 May 2022 07:45:00 +0000
Message-ID: <169636.rc863540900@nixpkgs.nixlore.dev>
In-Reply-To: <169636.rc855661762@nixpkgs.nixlore.dev>
References: <169636@nixpkgs.nixlore.dev> <169636.rc855661762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169636#discussion_r863540900
X-GitHub-Login: SuperSandro2000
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

No it's not. People startet to do this but replacing the name of the program everywhere with pname just makes things harder.
