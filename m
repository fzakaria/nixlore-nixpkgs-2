From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openboardview: Init at 8.0
Date: Mon, 11 Jan 2021 07:19:15 +0000
Message-ID: <108999.rc554828514@nixpkgs.nixlore.dev>
In-Reply-To: <108999.patch.491339a6f64d@nixpkgs.nixlore.dev>
References: <108999@nixpkgs.nixlore.dev> <108999.patch.491339a6f64d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108999#discussion_r554828514
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/openboardviewer/default.nix b/pkgs/applications/science/electronics/openboardviewer/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    owner = "OpenBoardView";
> +    repo = pname;
> +    rev = "45edcee7e4c67cd90522d070431c920214002027";
> +    sha256 = "1wxr8c8zyxxp4addww6ml5a0pyknvb4lph1hd0lhzx4asjwjnz46";
> +    fetchSubmodules = true;
> +  };
> +
> +  src_egl = fetchurl {

Please move this into a let in.
