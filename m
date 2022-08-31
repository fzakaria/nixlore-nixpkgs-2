From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cemu-ti: 1.3 -> unstable-2022-06-29
Date: Wed, 31 Aug 2022 19:44:55 +0000
Message-ID: <188939.rc959963281@nixpkgs.nixlore.dev>
In-Reply-To: <188939.patch.b2bb7c13488b@nixpkgs.nixlore.dev>
References: <188939@nixpkgs.nixlore.dev> <188939.patch.b2bb7c13488b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188939#discussion_r959963281
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/cemu-ti/default.nix b/pkgs/applications/science/math/cemu-ti/default.nix
> @@ -1,52 +1,40 @@
> [...]
> -    "CONFIG+=ltcg"
>    ];
>  
>    meta = with lib; {
> -    changelog = "https://github.com/CE-Programming/CEmu/releases/tag/v${version}";
>      description = "Third-party TI-84 Plus CE / TI-83 Premium CE emulator, focused on developer features";
>      homepage = "https://ce-programming.github.io/CEmu";
>      license = licenses.gpl3;

While we are at it: https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206
