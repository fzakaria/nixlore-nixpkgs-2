From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giph: Init at 1.1.1
Date: Tue, 30 Mar 2021 07:46:27 +0000
Message-ID: <117960.rc603860129@nixpkgs.nixlore.dev>
In-Reply-To: <117960.patch.72597be75156@nixpkgs.nixlore.dev>
References: <117960@nixpkgs.nixlore.dev> <117960.patch.72597be75156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117960#discussion_r603860129
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/giph/default.nix b/pkgs/applications/video/giph/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    owner = "phisch";
> +    repo = "giph";
> +    rev = version;
> +    sha256 = "19l46m1f32b3bagzrhaqsfnl5n3wbrmg3sdy6fdss4y1yf6nqayk";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace src/giph \

Wrapping the resulting binary is probably easier then replacing all hardcoded paths.
