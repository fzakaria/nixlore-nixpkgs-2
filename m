From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.future-stubs: init at 0.18.0.0
Date: Fri, 12 Aug 2022 22:35:07 +0000
Message-ID: <186135.rc944911751@nixpkgs.nixlore.dev>
In-Reply-To: <186135.patch.2a88a30a57fe@nixpkgs.nixlore.dev>
References: <186135@nixpkgs.nixlore.dev> <186135.patch.2a88a30a57fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186135#discussion_r944911751
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/future-stubs/002-add-py.typed-files.patch b/pkgs/development/python-modules/future-stubs/002-add-py.typed-files.patch
> @@ -0,0 +1,16 @@
> [...]
> +--- a/MANIFEST.in
> ++++ b/MANIFEST.in
> +@@ -3,3 +3,5 @@ prune tests
> + prune stubs
> + recursive-exclude src *.py
> + recursive-include src *.pyi
> ++include src/future/py.typed
> ++include src/past/py.typed

not a blocker for this PR, but this should probably be upstreamed. Nothing nixpkgs specific about it.
