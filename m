From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phoc: 0.27.0 -> 0.31.0
Date: Sat, 30 Sep 2023 12:03:22 +0000
Message-ID: <258051.rc1341951572@nixpkgs.nixlore.dev>
In-Reply-To: <258051.rc1341501850@nixpkgs.nixlore.dev>
References: <258051@nixpkgs.nixlore.dev> <258051.rc1341501850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258051#discussion_r1341951572
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/phoc/gmobile-dependency.patch b/pkgs/applications/misc/phoc/gmobile-dependency.patch
> @@ -0,0 +1,18 @@
> [...]
> + math           = cc.find_library('m')
> +-gmobile        = subproject('gmobile',
> +-                   default_options: [
> +-                   'examples=false',
> +-                   'gtk_doc=false',
> +-                   'tests=false',
> +-                 ])
> ++gmobile        = dependency('gmobile')

Stale
