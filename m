From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] initool: init at 0.10.0
Date: Sat, 04 Feb 2023 21:36:36 +0000
Message-ID: <214575.rc1096589045@nixpkgs.nixlore.dev>
In-Reply-To: <214575.patch.4bb112a84af3@nixpkgs.nixlore.dev>
References: <214575@nixpkgs.nixlore.dev> <214575.patch.4bb112a84af3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214575#discussion_r1096589045
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/initool/default.nix b/pkgs/development/tools/initool/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Manipulate INI files from the command line";
> +    homepage = "https://github.com/dbohdan/initool";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ e1mo ];
> +  };

Add `platforms`.

(and optionally a `changelog` link)
