From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bashblog: init at unstable-2022-03-26
Date: Thu, 21 Apr 2022 23:42:04 +0000
Message-ID: <169636.rc855667111@nixpkgs.nixlore.dev>
In-Reply-To: <169636.rc855661762@nixpkgs.nixlore.dev>
References: <169636@nixpkgs.nixlore.dev> <169636.rc855661762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169636#discussion_r855667111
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

Although this is true, I prefer to leave this static.
