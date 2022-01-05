From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymusic-dl: init at 3.0.1
Date: Wed, 05 Jan 2022 07:46:45 +0000
Message-ID: <153564.rc778605607@nixpkgs.nixlore.dev>
In-Reply-To: <153564.r844294123@nixpkgs.nixlore.dev>
References: <153564@nixpkgs.nixlore.dev> <153564.r844294123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153564#discussion_r778605607
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymusic-dl/default.nix b/pkgs/development/python-modules/pymusic-dl/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  checkInputs = [
> +    pytest
> +  ];
> +
> +  meta = with lib; {
> +    description = "Search and download music from multiple sources";
> +    homepage = "https://github.com/0xHJK/music-dl";
> +    license = licenses.mit;

A maintainer is required. See https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
