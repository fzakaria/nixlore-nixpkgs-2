From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Tue, 19 Oct 2021 07:56:13 +0000
Message-ID: <141883.rc731591843@nixpkgs.nixlore.dev>
In-Reply-To: <141883.patch.50e94b9f2fa1@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.patch.50e94b9f2fa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r731591843
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openvg/default.nix b/pkgs/development/libraries/openvg/default.nix
> @@ -56,4 +60,45 @@ rec {
> [...]
> +      rev = "2a04624e7dd14d53cd1b7e828bd0f6aea689aeba";
> +      sha256 = "KpQ82ZHjmH+toonmt+M/YCnw/crhb0OlzPKUO729THU=";
> +      # 2 commits ahead: https://github.com/pwiecz/MonkVG/commits/master
> +    };
> +
> +    # type conflict. guess: openGL desktop uses double, not float
> +    # https://github.com/micahpearlman/MonkVG/issues/47
> +    patchPhase = ''

Commands should always be run in postPatch
