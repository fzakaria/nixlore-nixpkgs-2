From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netevent: init at 20201018
Date: Sun, 18 Oct 2020 22:21:24 +0000
Message-ID: <101019.rc507225347@nixpkgs.nixlore.dev>
In-Reply-To: <101019.patch.329c968e50a1@nixpkgs.nixlore.dev>
References: <101019@nixpkgs.nixlore.dev> <101019.patch.329c968e50a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101019#discussion_r507225347
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/netevent/default.nix b/pkgs/tools/inputmethods/netevent/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    sha256 = "0myk91pmim0m51h4b8hplkbxvns0icvfmv0401r0hw8md828nh5c";
> +  };
> +
> +  buildInputs = [ docutils ];
> +
> +  outputs = [ "out" "doc" "man" ];
> +
> +  RST2MAN = "rst2man";

It looks like this isn't necessary, netevent already uses rst2man from PATH under this name
