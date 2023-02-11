From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubeshark: init at 38.5
Date: Sat, 11 Feb 2023 21:27:41 +0000
Message-ID: <215481.rc1103699431@nixpkgs.nixlore.dev>
In-Reply-To: <215481.patch.0fcc1b8ef832@nixpkgs.nixlore.dev>
References: <215481@nixpkgs.nixlore.dev> <215481.patch.0fcc1b8ef832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215481#discussion_r1103699431
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubeshark/default.nix b/pkgs/applications/networking/cluster/kubeshark/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +      --fish <($out/bin/kubeshark completion fish) \
> +      --zsh <($out/bin/kubeshark completion zsh)
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://kubeshark.co/";
> +    changelog = "https://github.com/kubeshark/kubeshark/releases/tag/${version}";
> +    description = " The API Traffic Viewer for Kubernetes";

```suggestion
    description = "The API Traffic Viewer for Kubernetes";
```
