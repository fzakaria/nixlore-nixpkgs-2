From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awsrm: init at 0.4.0
Date: Fri, 20 May 2022 21:39:31 +0000
Message-ID: <173742.rc878560052@nixpkgs.nixlore.dev>
In-Reply-To: <173742.patch.1a4c30a35384@nixpkgs.nixlore.dev>
References: <173742@nixpkgs.nixlore.dev> <173742.patch.1a4c30a35384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173742#discussion_r878560052
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awsrm/default.nix b/pkgs/tools/admin/awsrm/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-KAujqYDtZbCBRO5WK9b9mxqe84ZllbBoO2tLnDH/bdo=";
> +  };
> +
> +  vendorSha256 = "sha256-CldEAeiFH7gdFNLbIe/oTzs8Pdnde7EqLr7vP7SMDGU=";
> +
> +  ldflags = [ "-s" "-w" "-X github.com/jckuester/awsrm/internal.version=${version}" "-X github.com/jckuester/awsrm/internal.commit=${src.rev}" "-X github.com/jckuester/awsrm/internal.date=unknown" ];

Please also short this
