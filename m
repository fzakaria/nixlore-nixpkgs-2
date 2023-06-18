From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] github-copilot-intellij-agent: init at 1.2.8.2631
Date: Sun, 18 Jun 2023 23:21:08 +0000
Message-ID: <201518.rc1233403989@nixpkgs.nixlore.dev>
In-Reply-To: <201518.patch.de7d05b9f6c9@nixpkgs.nixlore.dev>
References: <201518@nixpkgs.nixlore.dev> <201518.patch.de7d05b9f6c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201518#discussion_r1233403989
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/github-copilot-intellij-agent/default.nix b/pkgs/development/tools/github-copilot-intellij-agent/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    longDescription = ''
> +      The GitHub copilot IntelliJ plugin's native component, patched for Nix(OS) compatibility.
> +      bin/copilot-agent must be symlinked into the plugin directory, replacing the existing binary.
> +
> +      For example:
> +
> +      ```shell
> +      ln -s /run/current-system/sw/bin/copilot-agent ~/.local/share/JetBrains/IntelliJIdea2022.2/github-copilot-intellij/copilot-agent/bin/copilot-agent-linux

```suggestion
      ln -fs /run/current-system/sw/bin/copilot-agent ~/.local/share/JetBrains/IntelliJIdea2022.2/github-copilot-intellij/copilot-agent/bin/copilot-agent-linux
```

the hardcoded version number is not that nice. Is there no better way?
