From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onedrivegui: init at 1.0.3
Date: Mon, 23 Oct 2023 07:34:06 +0000
Message-ID: <259224.rc1368236876@nixpkgs.nixlore.dev>
In-Reply-To: <259224.rc1367984376@nixpkgs.nixlore.dev>
References: <259224@nixpkgs.nixlore.dev> <259224.rc1367984376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259224#discussion_r1368236876
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onedrivegui/package.nix b/pkgs/by-name/on/onedrivegui/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +    )
> +  '';
> +
> +in
> +python3Packages.buildPythonApplication rec {
> +  pname = "onedrivegui";
> +  inherit version;
> +  disabled = python3Packages.pythonOlder "3.0";

> Do we know which exact version (3.x) is needed?

No, there is no mention of minimum python version that I could find. I don't know what a sensible default would be so I just went with 3.0. Happy to set to something else.
