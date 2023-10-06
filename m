From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libflame: 3.0 -> 4.1
Date: Fri, 06 Oct 2023 03:21:26 +0000
Message-ID: <259266.rc1348202667@nixpkgs.nixlore.dev>
In-Reply-To: <259266.patch.e6595dc7d48e@nixpkgs.nixlore.dev>
References: <259266@nixpkgs.nixlore.dev> <259266.patch.e6595dc7d48e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259266#discussion_r1348202667
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ao/aocl-utils/package.nix b/pkgs/by-name/ao/aocl-utils/package.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  meta = with lib; {
> +    description = "Interface to all AMD AOCL libraries to access CPU features";
> +    homepage = "https://github.com/amd/aocl-utils";
> +    license = licenses.bsd3;
> +    maintainers = [ maintainers.markuskowa ];

Missing platforms
