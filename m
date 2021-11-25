From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octoprint.python.pkgs.octolapse: init at 0.4.1
Date: Thu, 25 Nov 2021 00:02:57 +0000
Message-ID: <136513.rc756489054@nixpkgs.nixlore.dev>
In-Reply-To: <136513.patch.2fe87635b523@nixpkgs.nixlore.dev>
References: <136513@nixpkgs.nixlore.dev> <136513.patch.2fe87635b523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136513#discussion_r756489054
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/file-read-backwards/default.nix b/pkgs/development/python-modules/file-read-backwards/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  src = fetchPypi {
> +    pname = "file_read_backwards";
> +    inherit version;
> +    sha256 = "fd50d9089b412147ea3c6027e2ad905f977002db2918cf315d64eed23d6d6eb8";
> +  };
> +
> +  checkInputs = [ mock ];
> +

Please add a pythonImportsCheck.
