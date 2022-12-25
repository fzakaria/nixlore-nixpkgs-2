From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ax25-tools: init at 0.0.10-rc5
Date: Sun, 25 Dec 2022 08:47:25 +0000
Message-ID: <207585.rc1056919734@nixpkgs.nixlore.dev>
In-Reply-To: <207585.patch.37d4940fbded@nixpkgs.nixlore.dev>
References: <207585@nixpkgs.nixlore.dev> <207585.patch.37d4940fbded@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207585#discussion_r1056919734
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/ax25-tools/default.nix b/pkgs/applications/radio/ax25-tools/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "ax25-tools";
> +  version = "0.0.10-rc5";
> +
> +  buildInputs = [ libax25 ];
> +
> +  # Due to recent unsolvable administrative domain problems with linux-ax25.org,

Not sure how much this comment is needed.
