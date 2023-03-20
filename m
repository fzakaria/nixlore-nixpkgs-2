From: "MortenSlingsby" <MortenSlingsby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.bytewax: init at 0.15.1
Date: Mon, 20 Mar 2023 11:33:28 +0000
Message-ID: <219366.rc1141983304@nixpkgs.nixlore.dev>
In-Reply-To: <219366.rc1141474512@nixpkgs.nixlore.dev>
References: <219366@nixpkgs.nixlore.dev> <219366.rc1141474512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219366#discussion_r1141983304
X-GitHub-Login: MortenSlingsby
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

@SuperSandro2000 Why has the hash been updated?
