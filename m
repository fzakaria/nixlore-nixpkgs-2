From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi-screenshot: init at 2023-07-02
Date: Wed, 21 Jun 2023 20:10:50 +0000
Message-ID: <235651.rc1237626884@nixpkgs.nixlore.dev>
In-Reply-To: <235651.patch.fa2f58df6481@nixpkgs.nixlore.dev>
References: <235651@nixpkgs.nixlore.dev> <235651.patch.fa2f58df6481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235651#discussion_r1237626884
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofi-screenshot/default.nix b/pkgs/applications/misc/rofi-screenshot/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    repo = pname;
> +    rev = "a3e7f424de21b31003fc7b3c6b9e032088a24a53";
> +    hash = "sha256-r28rHeUI60c3z57MdK5s4FE5xQYtBX6CEl5+/bJ/rpc=";
> +  };
> +
> +  patches = [ ./deps.patch ./out-directory.patch ];
> +
> +  buildInputs = [ makeWrapper ];

nativeBuildInputs
