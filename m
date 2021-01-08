From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rmview: init at 2.1
Date: Fri, 08 Jan 2021 18:48:13 +0000
Message-ID: <108798.rc554127658@nixpkgs.nixlore.dev>
In-Reply-To: <108798.rc554101554@nixpkgs.nixlore.dev>
References: <108798@nixpkgs.nixlore.dev> <108798.rc554101554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108798#discussion_r554127658
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/remarkable/rmview/default.nix b/pkgs/applications/misc/remarkable/rmview/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "bordaigorl";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0zyngirpg808k1pkyhrk43qr3i8ilvfci0wzwk4b5f6f9cmjs7kb";
> +  };
> +
> +  nativeBuildInputs = with python3Packages; [ pyqt5 wrapQtAppsHook ];

Yes, it's needed to have `pyrcc5` in line 18
