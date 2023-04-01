From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.bytewax: init at 0.15.1
Date: Sat, 01 Apr 2023 00:16:17 +0000
Message-ID: <219366.rc1155022420@nixpkgs.nixlore.dev>
In-Reply-To: <219366.rc1141474512@nixpkgs.nixlore.dev>
References: <219366@nixpkgs.nixlore.dev> <219366.rc1141474512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219366#discussion_r1155022420
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bytewax/default.nix b/pkgs/development/python-modules/bytewax/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  disabled = pythonAtLeast "3.11";
> +
> +  src = fetchFromGitHub {
> +    owner = "bytewax";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-E11IjE5cThVG88ZcpWSgrdjkkHgU05oyT4affEeXCIo=";

because ofborg fails and I took the hash from the logs. You maybe pasted a wrong one or didn't update it after testing or so.
