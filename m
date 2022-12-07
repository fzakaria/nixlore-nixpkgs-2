From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hugegraph: init at 1.0.0
Date: Wed, 07 Dec 2022 21:30:49 +0000
Message-ID: <200756.rc1042701646@nixpkgs.nixlore.dev>
In-Reply-To: <200756.rc1038655067@nixpkgs.nixlore.dev>
References: <200756@nixpkgs.nixlore.dev> <200756.rc1038655067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200756#discussion_r1042701646
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/janusgraph/wrapper.nix b/pkgs/servers/nosql/janusgraph/wrapper.nix
> @@ -0,0 +1,53 @@
> [...]
> +, jdk11
> +, makeWrapper
> +}:
> +
> +stdenv.mkDerivation {
> +  inherit (janusgraph-unwrapped) pname version;
> +
> +  src = janusgraph-unwrapped;

> I'm not sure if patching an already outdated build is a good use of our time and effort at this point.

I don't know java but one patch release should be fine.



> But I still think it is valuable to offer the latest official release. Would it be better if I called the from-binary package `janusgraph-bin`?

yes, sure but we do not need both. Please choose one.
