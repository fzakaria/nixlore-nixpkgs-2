From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-ktop: init at 0.3.5
Date: Mon, 17 Apr 2023 19:33:14 +0000
Message-ID: <226032.rc1169191503@nixpkgs.nixlore.dev>
In-Reply-To: <226032.patch.ad15a6f12ce7@nixpkgs.nixlore.dev>
References: <226032@nixpkgs.nixlore.dev> <226032.patch.ad15a6f12ce7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226032#discussion_r1169191503
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubectl-ktop/default.nix b/pkgs/applications/networking/cluster/kubectl-ktop/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  postInstall = ''
> +    mv $out/bin/ktop $out/bin/kubectl-ktop
> +  '';
> +
> +  meta = with lib; {
> +    description = "A top-like tool for your Kubernetes clusters";
> +    homepage = "https://github.com/vladimirvivien/ktop";
> +    changelog = "https://github.com/vladimirvivien/ktop/releases/tag/${version}";

```suggestion
    changelog = "https://github.com/vladimirvivien/ktop/releases/tag/v${version}";
```
