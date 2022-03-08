From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s5: init at 0.1.12
Date: Tue, 08 Mar 2022 14:45:04 +0000
Message-ID: <163136.rc821732946@nixpkgs.nixlore.dev>
In-Reply-To: <163136.patch.d06ff9a1e11a@nixpkgs.nixlore.dev>
References: <163136@nixpkgs.nixlore.dev> <163136.patch.d06ff9a1e11a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163136#discussion_r821732946
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/s5/default.nix b/pkgs/tools/security/s5/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  subPackages = [ "cmd/${pname}" ];
> +
> +  ldflags = [
> +    "-X main.version=v${version}"
> +  ];
> +
> +  vendorSha256 = "TrCIUeY0B+BsWNaUkDTEgrEaWfJKnID2mafj3ink+i8=";
> +  doCheck = true;

A comment would help in the future to identify the issue with the checks.
