From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] octoprint: 1.5.3 -> 1.6.1
Date: Sun, 22 Aug 2021 15:51:01 +0000
Message-ID: <135302.rc693521251@nixpkgs.nixlore.dev>
In-Reply-To: <135302.patch.9ec7deee8bcf@nixpkgs.nixlore.dev>
References: <135302@nixpkgs.nixlore.dev> <135302.patch.9ec7deee8bcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135302#discussion_r693521251
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/immutabledict/default.nix b/pkgs/development/python-modules/immutabledict/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-Zz+48w9G0j3TlAULl59bf0xTmJgrmevIVPuHPmRrlno=";
> +  };
> +
> +  meta = with lib; {
> +    description = "";
> +    homepage = "";

You forgot something here.
