From: "mofrim" <mofrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Thu, 13 May 2021 14:41:32 +0000
Message-ID: <120479.rc631862618@nixpkgs.nixlore.dev>
In-Reply-To: <120479.rc620677245@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev> <120479.rc620677245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#discussion_r631862618
X-GitHub-Login: mofrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/manim-community/default.nix b/pkgs/applications/video/manim-community/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +
> +  src = fetchPypi {
> +    pname = "manim";
> +    inherit version;
> +    sha256 = "e4284648cbb5d463c6dbced1d4e60fa9b68c14f4bb3b10c8eab0f8f49ca5da88";
> +  };
> +
> +  patches = [ ./remove-dependency-constraints.patch ];

cool! will do it that way.
