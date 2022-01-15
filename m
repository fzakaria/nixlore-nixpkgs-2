From: "sei40kr" <sei40kr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwg-bar: init at unstable-2021-09-23
Date: Sat, 15 Jan 2022 18:09:36 +0000
Message-ID: <155129.rc785338351@nixpkgs.nixlore.dev>
In-Reply-To: <155129.rc785336119@nixpkgs.nixlore.dev>
References: <155129@nixpkgs.nixlore.dev> <155129.rc785336119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155129#discussion_r785338351
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nwg-bar/default.nix b/pkgs/applications/misc/nwg-bar/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    repo = pname;
> +    rev = "7dd7df3cd9a9e78fe477e88e0f3cb97309d50ff5";
> +    sha256 = "sha256-piysF19WDjb/EGI9MBepYrOrQL9C1fsoq05AP8CYN58=";
> +  };
> +
> +  patches = [ ./fix-paths.patch ];
> +  postPatch = ''
> +    sed -i 's|@out@|'"''${out}"'|g' config/bar.json tools.go

@sikmir Thanks! I've fixed it.
