From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rehex: init at 0.3.1
Date: Sat, 21 Nov 2020 18:22:59 +0000
Message-ID: <104510.rc528226792@nixpkgs.nixlore.dev>
In-Reply-To: <104510.rc528223565@nixpkgs.nixlore.dev>
References: <104510@nixpkgs.nixlore.dev> <104510.rc528223565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104510#discussion_r528226792
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rehex/default.nix b/pkgs/applications/editors/rehex/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    jansson
> +    wxGTK30
> +  ];
> +
> +  src = fetchFromGitHub {
> +    owner = "solemnwarning";
> +    repo = pname;
> +    rev = "${version}";

Also done :sunglasses:
