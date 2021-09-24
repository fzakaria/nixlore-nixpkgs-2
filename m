From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] align: init at 1.1.3
Date: Fri, 24 Sep 2021 12:05:58 +0000
Message-ID: <137893.rc715555404@nixpkgs.nixlore.dev>
In-Reply-To: <137893.rc710360750@nixpkgs.nixlore.dev>
References: <137893@nixpkgs.nixlore.dev> <137893.rc710360750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137893#discussion_r715555404
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/align/default.nix b/pkgs/tools/text/align/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchFromGitHub {
> +    inherit owner rev;
> +    repo = pname;
> +    sha256 = "17gs3417633z71kc6l5zqg4b3rjhpn2v8qs8rnfrk4nbwzz4nrq3";
> +  };
> +
> +  doCheck = true;
> +

`buildGoModule` defaults to `doCheck = true`
https://github.com/NixOS/nixpkgs/blob/3360a376cb905ac40e77d5424089d4893e9cd157/pkgs/development/go-modules/generic/default.nix#L236
