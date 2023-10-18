From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetporch init at unstable-2023-10-16
Date: Wed, 18 Oct 2023 16:49:30 +0000
Message-ID: <258879.rc1364213947@nixpkgs.nixlore.dev>
In-Reply-To: <258879.rc1363790957@nixpkgs.nixlore.dev>
References: <258879@nixpkgs.nixlore.dev> <258879.rc1363790957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258879#discussion_r1364213947
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/jetporch/default.nix b/pkgs/tools/admin/jetporch/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  version = "0.0.1";
> +
> +  src = fetchFromSourcehut {
> +    owner = "jetporch";
> +    repo = "jetporch";
> +    rev = "v${version}";
> +    hash = "sha256-Gp/HnCM/+1wroC8gLRdm2BY/qadboPQyirYYvL7fED8=";
> +  };

The download still does not work. In fact I haven't found any versioned releases in that repo... I think it would be best to use the "unstable-YYYY-MM-DD" version scheme. See https://nixos.org/manual/nixpkgs/stable/#sec-package-naming
