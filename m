From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abaddon: init at 0.1.10
Date: Sun, 23 Apr 2023 21:13:20 +0000
Message-ID: <227776.rc1174653343@nixpkgs.nixlore.dev>
In-Reply-To: <227776.patch.9643042dcfaf@nixpkgs.nixlore.dev>
References: <227776@nixpkgs.nixlore.dev> <227776.patch.9643042dcfaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227776#discussion_r1174653343
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/abaddon/default.nix b/pkgs/applications/networking/instant-messengers/abaddon/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    owner = "uowuo";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-Q6rBTG1WJRV0Oat/8fbs7mWEzcQdN+MztzmNEFDEqDw=";
> +    fetchSubmodules = true;
> +  };
> +
> +  nativeBuildInputs = [ cmake copyDesktopItems makeWrapper pkg-config ];

```suggestion
  nativeBuildInputs = [ 
    cmake 
    copyDesktopItems 
    makeWrapper 
    pkg-config 
  ];

```
