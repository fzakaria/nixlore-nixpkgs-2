From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] u9fs: 20110513 -> unstable-2020-11-21
Date: Sun, 22 Nov 2020 17:17:01 +0000
Message-ID: <104576.rc528364892@nixpkgs.nixlore.dev>
In-Reply-To: <104576.patch.a85d7edd489c@nixpkgs.nixlore.dev>
References: <104576@nixpkgs.nixlore.dev> <104576.patch.a85d7edd489c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104576#discussion_r528364892
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/u9fs/default.nix b/pkgs/servers/u9fs/default.nix
> @@ -1,24 +1,26 @@
> [...]
> +  pname = "u9fs";
> +  version = "unstable-2020-11-21";
> +
>    src = fetchhg {
> -    url = "https://bitbucket.org/plan9-from-bell-labs/u9fs";
> -    rev = "9474edb23b11";
> +    url = "https://code.9front.org/hg/plan9front";
> +    rev = "6eef4d6a9bce";

Can you use the full hash? Making this hash ambiguous is quite easy.
