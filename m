From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gf: init at unstable-2022-06-22
Date: Sat, 02 Jul 2022 06:26:40 +0000
Message-ID: <179500.rc912327380@nixpkgs.nixlore.dev>
In-Reply-To: <179500.rc909134985@nixpkgs.nixlore.dev>
References: <179500@nixpkgs.nixlore.dev> <179500.rc909134985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179500#discussion_r912327380
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gf/default.nix b/pkgs/development/tools/misc/gf/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    sha256 = "1b9iggz50l9aksblg1lj64daf2l5kjnkixdw8qjjblp63xz668r7";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper pkg-config ];
> +  buildInputs = [ libX11 gdb ]
> +    ++ lib.optional freetypeSupport freetype;
> +
> +  inherit extensionFolder;

Now I understood it better. It uses preprocessor magic to include the extensions. It has the same effect as a patch file.
Now I have a better idea.
