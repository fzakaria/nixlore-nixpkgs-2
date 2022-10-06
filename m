From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeze: init at 1.1
Date: Thu, 06 Oct 2022 13:55:28 +0000
Message-ID: <193295.rc989082520@nixpkgs.nixlore.dev>
In-Reply-To: <193295.rc982815663@nixpkgs.nixlore.dev>
References: <193295@nixpkgs.nixlore.dev> <193295.rc982815663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193295#discussion_r989082520
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/freeze/default.nix b/pkgs/tools/security/freeze/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-ySwd7xs9JdJuBvqKC4jI/qA6qVHbYPPUEG7k6joSkRk=";
> +  };
> +
> +  vendorSha256 = "sha256-R8kdFweMhAUjJ8zJ7HdF5+/vllbNmARdhU4hOw4etZo=";
> +
> +  postInstall = lib.optionalString (!stdenv.isDarwin) ''
> +    mv $out/bin/Freeze $out/bin/$pname

Updated
