From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jefferson: init at 0.4.2
Date: Fri, 24 Feb 2023 11:54:45 +0000
Message-ID: <217843.rc1116886205@nixpkgs.nixlore.dev>
In-Reply-To: <217843.rc1116339889@nixpkgs.nixlore.dev>
References: <217843@nixpkgs.nixlore.dev> <217843.rc1116339889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217843#discussion_r1116886205
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jefferson/default.nix b/pkgs/development/python-modules/jefferson/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  version = "0.4.2";
> +  format = "pyproject";
> +
> +  src = fetchFromGitHub {
> +    owner = "onekey-sec";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-zW38vcDw4Jz5gO9IHrWRlvUznKvUyPbxkYMxn7VSTpA=";

applied
