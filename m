From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copilot-cli: init at 1.19.0
Date: Mon, 01 Aug 2022 12:31:48 +0000
Message-ID: <180844.rc934474448@nixpkgs.nixlore.dev>
In-Reply-To: <180844.patch.a9787960ea01@nixpkgs.nixlore.dev>
References: <180844@nixpkgs.nixlore.dev> <180844.patch.a9787960ea01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180844#discussion_r934474448
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/copilot-cli/default.nix b/pkgs/tools/admin/copilot-cli/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    "-s"
> +    "-w"
> +    "-X github.com/aws/copilot-cli/internal/pkg/version.Version=${version}"
> +    "-X github.com/aws/copilot-cli/internal/pkg/cli.binaryS3BucketPath=https://ecs-cli-v2-release.s3.amazonaws.com"
> +  ];
> +
> +  # only build copilot-cli module
> +  subPackages = [ "./cmd/copilot" ];

Or this
