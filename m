From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentofu: init at v1.6.0-alpha1
Date: Wed, 04 Oct 2023 21:23:28 +0000
Message-ID: <256307.rc1346483637@nixpkgs.nixlore.dev>
In-Reply-To: <256307.patch.7a9c41090e11@nixpkgs.nixlore.dev>
References: <256307@nixpkgs.nixlore.dev> <256307.patch.7a9c41090e11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256307#discussion_r1346483637
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/opentofu/default.nix b/pkgs/applications/networking/cluster/opentofu/default.nix
> @@ -0,0 +1,173 @@
> [...]
> +        export TF_SKIP_REMOTE_TESTS=1
> +      '';
> +
> +    subPackages = [ "./cmd/..." ];
> +
> +    meta = with lib; {
> +      description =
> +        "Tool for building, changing, and versioning infrastructure";

```suggestion
      description = "Tool for building, changing, and versioning infrastructure";
```
