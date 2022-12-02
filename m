From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nqptp: init at unstable-2022-09-12
Date: Fri, 02 Dec 2022 01:14:27 +0000
Message-ID: <203867.rc1037702512@nixpkgs.nixlore.dev>
In-Reply-To: <203867.patch.33c511a094f6@nixpkgs.nixlore.dev>
References: <203867@nixpkgs.nixlore.dev> <203867.patch.33c511a094f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203867#discussion_r1037702512
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/nqptp/default.nix b/pkgs/tools/networking/nqptp/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    repo = pname;
> +    owner = "mikebrady";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook pkg-config ];
> +
> +  meta = with lib; {
> +    inherit (src.meta) homepage;

Please write the homepage out so reviewers can easily visit it
