From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unciv: init at 3.12.8
Date: Mon, 18 Jan 2021 19:03:42 +0000
Message-ID: <91123.rc559752953@nixpkgs.nixlore.dev>
In-Reply-To: <91123.patch.52a7a2df1545@nixpkgs.nixlore.dev>
References: <91123@nixpkgs.nixlore.dev> <91123.patch.52a7a2df1545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91123#discussion_r559752953
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/unciv/default.nix b/pkgs/games/unciv/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://github.com/yairm210/Unciv/releases/download/${version}/Unciv.jar";
> +    sha256 = "14l54nj075rmy34li7gfr7b5v6wpvb81i4h2xlv9jj2ps38rk4yy";
> +  };
> +
> +  phases = "installPhase";
> +

```suggestion

```
