From: "SEbbaDK" <SEbbaDK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] i3wsr: init at 1.3.1
Date: Tue, 23 Mar 2021 17:55:59 +0000
Message-ID: <117377.rc599807099@nixpkgs.nixlore.dev>
In-Reply-To: <117377.rc599798357@nixpkgs.nixlore.dev>
References: <117377@nixpkgs.nixlore.dev> <117377.rc599798357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117377#discussion_r599807099
X-GitHub-Login: SEbbaDK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/wsr.nix b/pkgs/applications/window-managers/i3/wsr.nix
> @@ -0,0 +1,32 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1zpyncg29y8cv5nw0vgd69nywbj1ppxf6qfm4zc6zz0gk0vxy4pn";
> +  };
> +
> +  cargoSha256 = "0snys419d32anf73jcvrq8h9kp1fq0maqcxz6ww04yg2jv6j47nc";
> +
> +  nativeBuildInputs = [ libxcb python3 ];

Just checked again, and it doesn't. I removed `libxcb` as a build-time dependency.
