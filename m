From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neo: init at 0.6
Date: Mon, 27 Dec 2021 17:13:27 +0000
Message-ID: <150981.rc775582613@nixpkgs.nixlore.dev>
In-Reply-To: <150981.patch.16f9d42ea318@nixpkgs.nixlore.dev>
References: <150981@nixpkgs.nixlore.dev> <150981.patch.16f9d42ea318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150981#discussion_r775582613
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/neo/default.nix b/pkgs/applications/misc/neo/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    sha256 = "sha256-skXLT1td4dGdsu+wbX44Z2u5sDEOKXYVVys4Q6RayIk=";
> +  };
> +
> +  buildInputs = [ ncurses ];
> +
> +  meta = with lib; {
> +    description = ''Simulates the digital rain from "The Matrix"'';
> +    license = licenses.gpl3;

gpl3Only or gpl3Plus?
