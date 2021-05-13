From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rebar3-nix: init at 0.1.0
Date: Thu, 13 May 2021 17:18:43 +0000
Message-ID: <122632.rc631972183@nixpkgs.nixlore.dev>
In-Reply-To: <122632.patch.1064e2f612f9@nixpkgs.nixlore.dev>
References: <122632@nixpkgs.nixlore.dev> <122632.patch.1064e2f612f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122632#discussion_r631972183
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/rebar3-nix/default.nix b/pkgs/development/beam-modules/rebar3-nix/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "17w8m4aqqgvhpx3xyc7x2qzsrd3ybzc83ay50zs1gyd1b8csh2wf";
> +  };
> +
> +  meta = {
> +    description = "nix integration for rebar3";
> +    license = lib.licenses.bsd3;
> +    homepage = "https://github.com/erlang-nix/rebar3_nix";

Please add yourself as a maintainer when adding a new package.

https://nixos.org/manual/nixpkgs/stable/#reviewing-contributions-new-packages
