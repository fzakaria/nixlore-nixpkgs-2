From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix for darwin build.
Date: Tue, 08 Nov 2022 20:14:47 +0000
Message-ID: <200145.rc1017072813@nixpkgs.nixlore.dev>
In-Reply-To: <200145.patch.50c509ecf318@nixpkgs.nixlore.dev>
References: <200145@nixpkgs.nixlore.dev> <200145.patch.50c509ecf318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200145#discussion_r1017072813
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/surelog/default.nix b/pkgs/applications/science/logic/surelog/default.nix
> @@ -7,20 +7,30 @@
> [...]
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/chipsalliance/Surelog/commit/9a54efbd156becf65311a4272104810f36041fa6.patch";
> +      sha256 = "sha256-rU1Z/0wlVTgnPLqTN/87n+gI1iJ+6k/+sunVVd0ulhQ=";
> +      name = "parallel-test-running.patch";
> +    })
> +  ];

Why do we need this? When can we remove this again?

A comment would be helpful.
