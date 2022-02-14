From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kde/frameworks: 5.90 -> 5.91
Date: Mon, 14 Feb 2022 13:47:54 +0000
Message-ID: <159950.rc805858648@nixpkgs.nixlore.dev>
In-Reply-To: <159950.rc805813948@nixpkgs.nixlore.dev>
References: <159950@nixpkgs.nixlore.dev> <159950.rc805813948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159950#discussion_r805858648
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kde-frameworks/kdesu/default.nix b/pkgs/development/libraries/kde-frameworks/kdesu/default.nix
> @@ -10,5 +10,5 @@ mkDerivation {
>    buildInputs = [ kcoreaddons ki18n kpty kservice qtbase ];
>    propagatedBuildInputs = [ kpty ];
>    outputs = [ "out" "dev" ];
> -  patches = [ ./kdesu-search-for-wrapped-daemon-first.patch ];

I just wanted to get a head start on opening this PR so I removed it in hopes that someone  more experienced in this part of the code would help me. I've pushed a commit  with this change instead of the other faulty fix.

Thank you :pray:
