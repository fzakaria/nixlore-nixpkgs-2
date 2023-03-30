From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform: add completion
Date: Thu, 30 Mar 2023 22:11:40 +0000
Message-ID: <223926.rc1153838725@nixpkgs.nixlore.dev>
In-Reply-To: <223926.rc1153834665@nixpkgs.nixlore.dev>
References: <223926@nixpkgs.nixlore.dev> <223926.rc1153834665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223926#discussion_r1153838725
X-GitHub-Login: superherointj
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

To remove double `with` at meta.
Reasoning: https://github.com/atorres1985-contrib/nixpkgs/commit/451dfa6d84586b5cb83e6a7254689dff66b4523a
