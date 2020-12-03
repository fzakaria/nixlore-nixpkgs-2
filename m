From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jsonstreams: Init at 0.5.0
Date: Thu, 03 Dec 2020 23:08:25 +0000
Message-ID: <105819.rc535713117@nixpkgs.nixlore.dev>
In-Reply-To: <105819.patch.bc02955b2a4e@nixpkgs.nixlore.dev>
References: <105819@nixpkgs.nixlore.dev> <105819.patch.bc02955b2a4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105819#discussion_r535713117
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jsonstreams/default.nix b/pkgs/development/python-modules/jsonstreams/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    sha256 = "0c85fdqkj5k4b0v0ngx2d9qbmzdsvglh4j9k9h7508bvn7l8fa4b";
> +  };
> +
> +  propagatedBuildInputs = [ six ];
> +
> +  checkInputs = [ pytest ];

Is it not possible to use pytestCheckHook?
