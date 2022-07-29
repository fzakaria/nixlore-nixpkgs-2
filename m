From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] showmethekey: init at 1.7.3
Date: Fri, 29 Jul 2022 05:13:53 +0000
Message-ID: <183559.rc932874274@nixpkgs.nixlore.dev>
In-Reply-To: <183559.patch.5bf5bdcd8ae6@nixpkgs.nixlore.dev>
References: <183559@nixpkgs.nixlore.dev> <183559.patch.5bf5bdcd8ae6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183559#discussion_r932874274
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/showmethekey/default.nix b/pkgs/applications/video/showmethekey/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  pname = "showmethekey";
> +  version = "1.7.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "AlynxZhou";
> +    repo = "showmethekey";
> +    rev = "v${version}";
> +    fetchSubmodules = false;

This is the default (please remove the line).
