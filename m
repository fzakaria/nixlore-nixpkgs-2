From: "Trundle" <Trundle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumiPackages.pulumi-hcloud: init at 1.20.4
Date: Mon, 23 Oct 2023 10:51:11 +0000
Message-ID: <257331.rc1368478914@nixpkgs.nixlore.dev>
In-Reply-To: <257331.patch.db4ef6701d9b@nixpkgs.nixlore.dev>
References: <257331@nixpkgs.nixlore.dev> <257331.patch.db4ef6701d9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257331#discussion_r1368478914
X-GitHub-Login: Trundle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pulumi-packages/pulumi-hcloud.nix b/pkgs/tools/admin/pulumi-packages/pulumi-hcloud.nix
> @@ -0,0 +1,23 @@
> [...]
> +    "-X github.com/pulumi/${repo}/provider/pkg/version.Version=v${version}"
> +  ];
> +  __darwinAllowLocalNetworking = true;
> +  meta = with lib; {
> +    description = "A Hetzner Cloud Pulumi resource package, providing multi-language access to Hetzner Cloud";
> +    homepage = "https://github.com/pulumi/pulumi-hcloud";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ veehaitch trundle ];

```suggestion
    maintainers = with maintainers; [ tie ];
```
