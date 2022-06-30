From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phylactery: init at 0.1.1
Date: Thu, 30 Jun 2022 08:23:25 +0000
Message-ID: <179425.rc910747134@nixpkgs.nixlore.dev>
In-Reply-To: <179425.rc909679982@nixpkgs.nixlore.dev>
References: <179425@nixpkgs.nixlore.dev> <179425.rc909679982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179425#discussion_r910747134
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/phylactery/default.nix b/pkgs/servers/web-apps/phylactery/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchFromSourcehut {
> +    owner = "~cnx";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-HcpdPQ1WOMFNdfsZb//GvUVBCbmS3jARbcXjchlv2oE=";
> +  };
> +
> +  goDeps = null;

Thanks, didn't know that, probably not worth flexing though :smile:
