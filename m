From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glog: 0.4.0 -> 0.5.0, also enable tests
Date: Thu, 04 Nov 2021 01:32:30 +0000
Message-ID: <144561.rc742469485@nixpkgs.nixlore.dev>
In-Reply-To: <144561.rc742455056@nixpkgs.nixlore.dev>
References: <144561@nixpkgs.nixlore.dev> <144561.rc742455056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144561#discussion_r742469485
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glog/default.nix b/pkgs/development/libraries/glog/default.nix
> @@ -2,24 +2,15 @@
> [...]
> -    (fetchpatch {
> -      name = "glog-Fix-symbolize_unittest-for-musl-builds.patch";
> -      url = "https://github.com/google/glog/commit/834dd780bf1fe0704b8ed0350ca355a55f711a9f.patch";
> -      sha256 = "0k4lanxg85anyvjsj3mh93bcgds8gizpiamcy2zvs3yyfjl40awn";
> -    })
> -  ];
> -
>    postPatch = lib.optionalString stdenv.isDarwin ''

Done.
