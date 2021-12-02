From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add "Lightweight Music Server" application + service
Date: Thu, 02 Dec 2021 16:31:39 +0000
Message-ID: <147408.rc761266896@nixpkgs.nixlore.dev>
In-Reply-To: <147408.patch.be6076c8bcee@nixpkgs.nixlore.dev>
References: <147408@nixpkgs.nixlore.dev> <147408.patch.be6076c8bcee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147408#discussion_r761266896
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/lms/default.nix b/pkgs/servers/misc/lms/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +    description = "Lightweight / low memory music streaming server";
> +    longDescription = ''
> +      LMS is a self-hosted music streaming software: access your music
> +      collection from anywhere using a web interface or the subsonic API!
> +      Written in C++, it has a low memory footprint and even comes with a
> +      recommendation engine.
> +    '';
> +    homepage = https://github.com/epoupon/lms;

Since https://github.com/NixOS/rfcs/blob/master/rfcs/0045-deprecate-url-syntax.md these need to be quoted.
