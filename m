From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform: add completion
Date: Fri, 31 Mar 2023 01:43:59 +0000
Message-ID: <223926.rc1153934311@nixpkgs.nixlore.dev>
In-Reply-To: <223926.rc1153834665@nixpkgs.nixlore.dev>
References: <223926@nixpkgs.nixlore.dev> <223926.rc1153834665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223926#discussion_r1153934311
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform/default.nix b/pkgs/applications/networking/cluster/terraform/default.nix
> @@ -28,45 +29,58 @@ let
> [...]
> -      meta = with lib; {
> +      meta = {
>          description =
>            "Tool for building, changing, and versioning infrastructure";
>          homepage = "https://www.terraform.io/";
>          changelog = "https://github.com/hashicorp/terraform/blob/v${version}/CHANGELOG.md";
> -        license = licenses.mpl20;
> -        maintainers = with maintainers; [

That's to remove the `with`. That was @superherointj idea, though.
