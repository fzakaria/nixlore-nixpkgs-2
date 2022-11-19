From: "muscaln" <muscaln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] process-compose: init at 0.24.1
Date: Sat, 19 Nov 2022 11:56:15 +0000
Message-ID: <201877.rc1027080802@nixpkgs.nixlore.dev>
In-Reply-To: <201877.patch.030e5d815317@nixpkgs.nixlore.dev>
References: <201877@nixpkgs.nixlore.dev> <201877.patch.030e5d815317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201877#discussion_r1027080802
X-GitHub-Login: muscaln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/process-compose/default.nix b/pkgs/applications/misc/process-compose/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +      --bash <($out/bin/process-compose completion bash) \
> +      --zsh <($out/bin/process-compose completion zsh) \
> +      --fish <($out/bin/process-compose completion fish)
> +  '';
> +
> +  meta = with lib; {
> +    description =
> +      "Process Compose is like docker-compose, but for orchestrating a suite of processes, not containers.";

```suggestion
    description = "A simple and flexible scheduler and orchestrator to manage non-containerized applications";
```

https://nixos.org/manual/nixpkgs/stable/#var-meta-description
