From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.bytewax: init at 0.15.1
Date: Tue, 11 Apr 2023 19:14:16 +0000
Message-ID: <219366.rc1163225849@nixpkgs.nixlore.dev>
In-Reply-To: <219366.rc1141474512@nixpkgs.nixlore.dev>
References: <219366@nixpkgs.nixlore.dev> <219366.rc1141474512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219366#discussion_r1163225849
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

you have both locally cached, so thats why it works. Try collecting garbage and then you should only get the one from ofborg.
