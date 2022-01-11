From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] argocd: 2.2.1 -> 2.2.2
Date: Tue, 11 Jan 2022 01:20:27 +0000
Message-ID: <154369.rc781692287@nixpkgs.nixlore.dev>
In-Reply-To: <154369.patch.77f6728a0760@nixpkgs.nixlore.dev>
References: <154369@nixpkgs.nixlore.dev> <154369.patch.77f6728a0760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154369#discussion_r781692287
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/argocd/default.nix b/pkgs/applications/networking/cluster/argocd/default.nix
> @@ -2,18 +2,18 @@
>  
>  buildGoModule rec {
>    pname = "argocd";
> -  version = "2.2.1";
> +  version = "2.2.2";
>    commit = "122ecefc3abfe8b691a08d9f3cecf9a170cc8c37";

```suggestion
  commit = "03b17e0233e64787ffb5fcf65c740cc2a20822ba";
```
