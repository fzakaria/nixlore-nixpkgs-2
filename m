From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform: add completion
Date: Fri, 31 Mar 2023 09:13:48 +0000
Message-ID: <223926.rc1154233424@nixpkgs.nixlore.dev>
In-Reply-To: <223926.rc1154208291@nixpkgs.nixlore.dev>
References: <223926@nixpkgs.nixlore.dev> <223926.rc1154208291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223926#discussion_r1154233424
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform/default.nix b/pkgs/applications/networking/cluster/terraform/default.nix
> @@ -28,45 +29,58 @@ let
> [...]
> -      '';
>  
> -      preCheck = ''
> -        export HOME=$TMPDIR
> -        export TF_SKIP_REMOTE_TESTS=1
> +        installShellCompletion --bash --name terraform $completionBashPath
> +        installShellCompletion --zsh --name terraform $completionZshPath
> +        installShellCompletion --fish --name terraform $completionFishPath

Can you be more specific about what you think is incorrect here please?
