From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jira-cli-go: init at 0.3.0
Date: Fri, 20 May 2022 12:39:45 +0000
Message-ID: <173440.rc878101135@nixpkgs.nixlore.dev>
In-Reply-To: <173440.patch.bb49701db87b@nixpkgs.nixlore.dev>
References: <173440@nixpkgs.nixlore.dev> <173440.patch.bb49701db87b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173440#discussion_r878101135
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jira-cli-go/default.nix b/pkgs/development/tools/jira-cli-go/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    inherit version;
> +  };
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +  postInstall = ''
> +    installShellCompletion --cmd jira \
> +    --bash <($out/bin/jira completion bash) \
> +    --zsh <($out/bin/jira completion zsh)

```suggestion
      --bash <($out/bin/jira completion bash) \
      --zsh <($out/bin/jira completion zsh)
```
