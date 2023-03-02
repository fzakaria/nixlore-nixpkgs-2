From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] lisp-modules: replace with an implementation based on github:uthar/nix-cl
Date: Thu, 02 Mar 2023 16:59:24 +0000
Message-ID: <218870.rc1123432928@nixpkgs.nixlore.dev>
In-Reply-To: <218870.rc1123396534@nixpkgs.nixlore.dev>
References: <218870@nixpkgs.nixlore.dev> <218870.rc1123396534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218870#discussion_r1123432928
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/COPYING b/pkgs/development/lisp-modules/COPYING
> @@ -0,0 +1,22 @@
> +Copyright 2021-2023 Kasper Gałkowski
> +
> +Redistribution and use in source and binary forms, with or without
> +modification, are permitted provided that the following conditions are met:

Ah right, indeed the builder is another story.

I think as is the situation with the COPYING file is going towards implying false claims, so it needs fixing. I guess either packaging-from-upstream-repo or letting match Nixpkgs are perfect if you are OK with either, otherwise it's fine to isolate into subdirs so that COPYING would cover something clearly separated from things intended to be immediately edited by others.
