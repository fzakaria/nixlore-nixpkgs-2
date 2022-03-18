From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd: 2.2.5 -> 2.3.1
Date: Fri, 18 Mar 2022 21:47:59 +0000
Message-ID: <163522.rc830369655@nixpkgs.nixlore.dev>
In-Reply-To: <163522.patch.5e06fb887974@nixpkgs.nixlore.dev>
References: <163522@nixpkgs.nixlore.dev> <163522.patch.5e06fb887974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163522#discussion_r830369655
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/argocd/default.nix b/pkgs/applications/networking/cluster/argocd/default.nix
> @@ -1,26 +1,25 @@
> [...]
>    pname = "argocd";
> -  version = "2.2.5";
> -  commit = "8f981ccfcf942a9eb00bc466649f8499ba0455f5";
> +  version = "2.3.1";
> +  # Update this commit to match the above tag
> +  # TODO updadeScript for it
> +  commit = "b65c1699fa2a2daa031483a3890e6911eac69068";
>    tag = "v${version}";

```suggestion
  tag = "v${version}";
  # Update commit to match the tag above
  # TODO make updadeScript
  commit = "b65c1699fa2a2daa031483a3890e6911eac69068";
```
