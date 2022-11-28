From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rocm-related: misc changes
Date: Mon, 28 Nov 2022 11:06:42 +0000
Message-ID: <203412.rc1033407850@nixpkgs.nixlore.dev>
In-Reply-To: <203412.rc1033395619@nixpkgs.nixlore.dev>
References: <203412@nixpkgs.nixlore.dev> <203412.rc1033395619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203412#discussion_r1033407850
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rocwmma/default.nix b/pkgs/development/libraries/rocwmma/default.nix
> @@ -6,31 +6,24 @@
> [...]
> -assert buildDocs -> texlive != null;
> -assert buildDocs -> doxygen != null;
> -assert buildDocs -> sphinx != null;
> -assert buildDocs -> python3Packages != null;
> -
>  # Building tests isn't working for now
>  # undefined reference to symbol '_ZTIN7testing4TestE'
>  assert buildTests == false;

Because the tests don't work?
You mean something like ``broken = buildTests``?
