From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubergrunt: init at 0.7.11
Date: Sun, 26 Dec 2021 21:00:47 +0000
Message-ID: <151509.rc775284498@nixpkgs.nixlore.dev>
In-Reply-To: <151509.patch.a8b67b4f5d5b@nixpkgs.nixlore.dev>
References: <151509@nixpkgs.nixlore.dev> <151509.patch.a8b67b4f5d5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151509#discussion_r775284498
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubergrunt/default.nix b/pkgs/applications/networking/cluster/kubergrunt/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  postInstall = ''
> +    # The binary is named kubergrunt
> +    mv $out/bin/cmd $out/bin/kubergrunt
> +  '';
> +
> +  meta = with lib; {
> +    description =
> +      "Collection of commands to fill in the gaps between Terraform, Helm, and Kubectl";

```suggestion
    description = "Collection of commands to fill in the gaps between Terraform, Helm, and Kubectl";
```
