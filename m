From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virter: init at 0.25.0
Date: Sat, 08 Jul 2023 11:32:07 +0000
Message-ID: <242010.rc1257237853@nixpkgs.nixlore.dev>
In-Reply-To: <242010.patch.8dea8eeed97c@nixpkgs.nixlore.dev>
References: <242010@nixpkgs.nixlore.dev> <242010.patch.8dea8eeed97c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242010#discussion_r1257237853
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virter/default.nix b/pkgs/applications/virtualization/virter/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description =
> +      "A command line tool for simple creation and cloning of virtual machines based on libvirt";
> +    homepage = "https://github.com/LINBIT/virter";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ dit7ya ];

```suggestion
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ dit7ya ];
```
