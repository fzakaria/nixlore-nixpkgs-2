From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terragrunt: add to the meta
Date: Mon, 01 Feb 2021 17:05:23 +0000
Message-ID: <111586.rc567990072@nixpkgs.nixlore.dev>
In-Reply-To: <111586.patch.456f29a5e17e@nixpkgs.nixlore.dev>
References: <111586@nixpkgs.nixlore.dev> <111586.patch.456f29a5e17e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111586#discussion_r567990072
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terragrunt/default.nix b/pkgs/applications/networking/cluster/terragrunt/default.nix
> @@ -23,9 +23,11 @@ buildGoModule rec {
> [...]
>    meta = with lib; {
> +    homepage = "https://terragrunt.gruntwork.io";
> +    changelog = "https://github.com/gruntwork-io/terragrunt/releases/tag/v${version}";
>      description = "A thin wrapper for Terraform that supports locking for Terraform state and enforces best practices";
> -    homepage = "https://github.com/gruntwork-io/terragrunt/";
>      license = licenses.mit;
>      maintainers = with maintainers; [ peterhoeg jk ];
> +    platforms = platforms.all;

```suggestion
```

Not required when using buildGoModule. Also all has more systems than buildGoModule supports.
