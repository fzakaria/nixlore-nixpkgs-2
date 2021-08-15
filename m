From: "dan4ik605743" <dan4ik605743@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tagutil: init at 3.1
Date: Sun, 15 Aug 2021 08:12:14 +0000
Message-ID: <134117.rc689050272@nixpkgs.nixlore.dev>
In-Reply-To: <134117.rc689049094@nixpkgs.nixlore.dev>
References: <134117@nixpkgs.nixlore.dev> <134117.rc689049094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134117#discussion_r689050272
X-GitHub-Login: dan4ik605743
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/tagutil/default.nix b/pkgs/applications/audio/tagutil/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-oY1aGl5CKVtpOfh8Wskio/huWYMiPuxWPqxlooTutcw=";
> +  };
> +
> +  cmakeFlags = [
> +    "../src"
> +  ];

ok
