From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ani-cli: init at 1.9
Date: Sun, 27 Mar 2022 13:44:52 +0000
Message-ID: <163384.rc835909980@nixpkgs.nixlore.dev>
In-Reply-To: <163384.rc825437133@nixpkgs.nixlore.dev>
References: <163384@nixpkgs.nixlore.dev> <163384.rc825437133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163384#discussion_r835909980
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/ani-cli/default.nix b/pkgs/applications/video/ani-cli/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    repo = "ani-cli";
> +    rev = "v${version}";
> +    sha256 = "sha256-oYiq3Mnuhba5NELJXqVN3gY/d0RfQIqW13YtdcmYKK4=";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  dontBuild = true;

Source? Pretty sure we can just use them when there's nothing to configure/build.
