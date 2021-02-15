From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cicero-tui: init at 0.1.4
Date: Mon, 15 Feb 2021 09:29:44 +0000
Message-ID: <113131.rc576050752@nixpkgs.nixlore.dev>
In-Reply-To: <113131.rc575907219@nixpkgs.nixlore.dev>
References: <113131@nixpkgs.nixlore.dev> <113131.rc575907219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113131#discussion_r576050752
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cicero-tui/default.nix b/pkgs/tools/misc/cicero-tui/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    sha256 = "1bz2y37qf9c3fxc73chb42rffdivp5krczhgd9rnwq5r6n6bdgq7";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +  ];
> +  buildInputs = [

I didn't see any change in the functionnalities but now cicero-tui is linking to libfontconfig.
