From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] karmor: init at 0.11.1
Date: Tue, 03 Jan 2023 22:26:09 +0000
Message-ID: <207794.rc1061004122@nixpkgs.nixlore.dev>
In-Reply-To: <207794.patch.667a135e4c77@nixpkgs.nixlore.dev>
References: <207794@nixpkgs.nixlore.dev> <207794.patch.667a135e4c77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207794#discussion_r1061004122
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/karmor/default.nix b/pkgs/applications/networking/cluster/karmor/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    repo = "kubearmor-client";
> +    rev = "v${version}";
> +    hash = "sha256-s1G5ZcXtjL9TxYpEUvnqiQXaY7OFUwCDXFongRM48Xk=";
> +  };
> +
> +  vendorHash = "sha256-VvjcGiBxK2OVvIEc/ScwUT6zJZTccnXu/JfXKXc5WNY=";
> +
> +  nativeBuildInputs = [installShellFiles];

```suggestion
  nativeBuildInputs = [ installShellFiles ];
```
