From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppreference-doc: init at 2022.07.30
Date: Sun, 04 Sep 2022 10:00:10 +0000
Message-ID: <188549.rc962285457@nixpkgs.nixlore.dev>
In-Reply-To: <188549.rc962285078@nixpkgs.nixlore.dev>
References: <188549@nixpkgs.nixlore.dev> <188549.rc962285078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188549#discussion_r962285457
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/cppreference-doc/default.nix b/pkgs/development/misc/cppreference-doc/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  passthru = { inherit pname version; };
> +
> +  meta = with lib; {
> +    description = "C++ standard library reference";
> +    homepage = "https://en.cppreference.com";
> +    license = licenses.cc-by-sa-30;
> +    maintainers = with maintainers; [ panicgh ];
> +    platforms = platforms.all;

Normally we set this if the license does not allow redistributing via hydra or the derivation is to big or it makes no sense to cache it. I think it is fine to keep it here.
