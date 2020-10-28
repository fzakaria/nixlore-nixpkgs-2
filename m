From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kdeApplications: 20.08.1 -> 20.08.2
Date: Wed, 28 Oct 2020 13:34:13 +0000
Message-ID: <101906.rc513445625@nixpkgs.nixlore.dev>
In-Reply-To: <101906.patch.72f71b1548dc@nixpkgs.nixlore.dev>
References: <101906@nixpkgs.nixlore.dev> <101906.patch.72f71b1548dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101906#discussion_r513445625
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/zanshin/default.nix b/pkgs/applications/office/zanshin/default.nix
> @@ -1,10 +1,18 @@
> -{

To the commit message: Shouldn't be "broken after the 20.08.2 upgrade"? It would be also nicer to comment near the `broken = true` why is it broken.
