From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] argocd: 2.2.3 -> 2.2.5
Date: Fri, 11 Feb 2022 05:45:46 +0000
Message-ID: <159010.rc804371910@nixpkgs.nixlore.dev>
In-Reply-To: <159010.patch.1def8c952d40@nixpkgs.nixlore.dev>
References: <159010@nixpkgs.nixlore.dev> <159010.patch.1def8c952d40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159010#discussion_r804371910
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/argocd/default.nix b/pkgs/applications/networking/cluster/argocd/default.nix
> @@ -2,15 +2,15 @@
>  
>  buildGoModule rec {
>    pname = "argocd";
> -  version = "2.2.3";
> +  version = "2.2.5";
>    commit = "afbd59ba636cfd999fe6ead8a84323413882e230";

```suggestion
  commit = "8f981ccfcf942a9eb00bc466649f8499ba0455f5";
```
