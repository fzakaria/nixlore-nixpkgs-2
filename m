From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] argocd: 2.2.0 -> 2.2.1
Date: Fri, 24 Dec 2021 10:41:12 +0000
Message-ID: <151934.rc774972164@nixpkgs.nixlore.dev>
In-Reply-To: <151934.patch.668cc2b160e2@nixpkgs.nixlore.dev>
References: <151934@nixpkgs.nixlore.dev> <151934.patch.668cc2b160e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151934#discussion_r774972164
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/argocd/default.nix b/pkgs/applications/networking/cluster/argocd/default.nix
> @@ -2,15 +2,15 @@
>  
>  buildGoModule rec {
>    pname = "argocd";
> -  version = "2.2.0";
> +  version = "2.2.1";
>    commit = "6da92a8e8103ce4145bb0fe2b7e952be79c9ff0a";

```suggestion
  commit = "122ecefc3abfe8b691a08d9f3cecf9a170cc8c37";
```
