From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virter: init at 0.25.0
Date: Sat, 08 Jul 2023 11:31:40 +0000
Message-ID: <242010.rc1257237693@nixpkgs.nixlore.dev>
In-Reply-To: <242010.patch.8dea8eeed97c@nixpkgs.nixlore.dev>
References: <242010@nixpkgs.nixlore.dev> <242010.patch.8dea8eeed97c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242010#discussion_r1257237693
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virter/default.nix b/pkgs/applications/virtualization/virter/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  ];
> +
> +  # requires network access
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description =
> +      "A command line tool for simple creation and cloning of virtual machines based on libvirt";

```suggestion
    description = "A command line tool for simple creation and cloning of virtual machines based on libvirt";
```
