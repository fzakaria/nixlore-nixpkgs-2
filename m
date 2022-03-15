From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mopidy-ytmusic: 0.3.2 -> 0.3.5
Date: Tue, 15 Mar 2022 18:22:50 +0000
Message-ID: <155508.rc827288000@nixpkgs.nixlore.dev>
In-Reply-To: <155508.rc827051435@nixpkgs.nixlore.dev>
References: <155508@nixpkgs.nixlore.dev> <155508.rc827051435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155508#discussion_r827288000
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mopidy/ytmusic.nix b/pkgs/applications/audio/mopidy/ytmusic.nix
> @@ -16,10 +16,14 @@ python3Packages.buildPythonApplication rec {
>      python3Packages.pytube
>    ];
>  
> -  doCheck = false;

Also we could add a pytonImportsCheck regardless of tests.
