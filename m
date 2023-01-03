From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] karmor: init at 0.11.1
Date: Tue, 03 Jan 2023 22:26:00 +0000
Message-ID: <207794.rc1061004022@nixpkgs.nixlore.dev>
In-Reply-To: <207794.patch.667a135e4c77@nixpkgs.nixlore.dev>
References: <207794@nixpkgs.nixlore.dev> <207794.patch.667a135e4c77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207794#discussion_r1061004022
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/karmor/default.nix b/pkgs/applications/networking/cluster/karmor/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +      --fish <($out/bin/karmor completion fish) \
> +      --zsh  <($out/bin/karmor completion zsh)
> +  '';
> +
> +  meta = with lib; {
> +    description = "A client tool to help manage KubeArmor";
> +    homepage = "https://kubearmor.io";
> +    changelog = "https://github.com/${src.owner}/${src.repo}/-/releases/v${version}";

```suggestion
    changelog = "https://github.com/kubearmor/kubearmor-client/releases/v${version}";
```
