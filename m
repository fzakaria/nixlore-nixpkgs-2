From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentofu: init at v1.6.0-alpha1
Date: Fri, 29 Sep 2023 12:02:09 +0000
Message-ID: <256307.rc1341282907@nixpkgs.nixlore.dev>
In-Reply-To: <256307.patch.7a9c41090e11@nixpkgs.nixlore.dev>
References: <256307@nixpkgs.nixlore.dev> <256307.patch.7a9c41090e11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256307#discussion_r1341282907
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/opentofu/default.nix b/pkgs/applications/networking/cluster/opentofu/default.nix
> @@ -0,0 +1,173 @@
> [...]
> +
> +    subPackages = [ "." ];
> +
> +    meta = with lib; {
> +      description =
> +        "Tool for building, changing, and versioning infrastructure";
> +      homepage = "https://opentofu.org/";
> +      changelog = "https://github.com/opentofu/opentofu/blob/${version}/CHANGELOG.md";

Currently, I'm pretty sure this evaluates to https://github.com/opentofu/opentofu/blob/unstable-2023-09-20/CHANGELOG.md

It probably should be the `src.revision` instead https://github.com/opentofu/opentofu/blob/922f61d84742804dc4357a90ae56c20a07a80683/CHANGELOG.md
