From: "zekestephens" <zekestephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-subidy: init at 1.0.0
Date: Sat, 06 Feb 2021 02:26:43 +0000
Message-ID: <104772.rc571342032@nixpkgs.nixlore.dev>
In-Reply-To: <104772.rc546210307@nixpkgs.nixlore.dev>
References: <104772@nixpkgs.nixlore.dev> <104772.rc546210307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104772#discussion_r571342032
X-GitHub-Login: zekestephens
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

That was a mistake; I initially used one of the other Mopidy extensions as a template for this one.
