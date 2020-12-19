From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-subidy: init at 1.0.0
Date: Sat, 19 Dec 2020 08:23:18 +0000
Message-ID: <104772.rc546210307@nixpkgs.nixlore.dev>
In-Reply-To: <104772.patch.d86726aebf4b@nixpkgs.nixlore.dev>
References: <104772@nixpkgs.nixlore.dev> <104772.patch.d86726aebf4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104772#discussion_r546210307
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mopidy/subidy.nix b/pkgs/applications/audio/mopidy/subidy.nix
> @@ -0,0 +1,25 @@
> [...]
> +  checkInputs = with pythonPackages; [ pytestCheckHook ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://www.mopidy.com/";
> +    description = "Mopidy extension for playing music from a Subsonic-compatible Music Server";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ wenngle ];
> +    hydraPlatforms = [];

Why shouldn't it be build on the hydra?
