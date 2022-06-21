From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hollywood: init at 1.22
Date: Tue, 21 Jun 2022 11:09:39 +0000
Message-ID: <178252.rc902481992@nixpkgs.nixlore.dev>
In-Reply-To: <178252.rc902098020@nixpkgs.nixlore.dev>
References: <178252@nixpkgs.nixlore.dev> <178252.rc902098020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178252#discussion_r902481992
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hollywood/default.nix b/pkgs/applications/misc/hollywood/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  version = "1.22";
> +  src = fetchFromGitHub {
> +    owner = "dustinkirkland";
> +    repo = "hollywood";
> +    rev = "35275a68c37bbc39d8b2b0e4664a0c2f5451e5f6";
> +    sha256 = "sha256-faIm1uXERvIDZ6SK6uarVkWGNJskAroHgq5Cg7nUZc4=";
> +  };
> +  nativeBuildInputs = [ makeWrapper ];

Done
