From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Added maintainers for Red Code Labs packages
Date: Fri, 17 Dec 2021 00:39:28 +0000
Message-ID: <151030.rc771015619@nixpkgs.nixlore.dev>
In-Reply-To: <151030.patch.28fc85f229cf@nixpkgs.nixlore.dev>
References: <151030@nixpkgs.nixlore.dev> <151030.patch.28fc85f229cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151030#discussion_r771015619
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -247,6 +247,15 @@ with lib.maintainers; {
> [...]
>  
> +  redcodelabs = {
> +    members = [
> +      unrooted
> +      wr0belj
> +      wintrmvte
> +    ];
> +    scope = "Maintain Red Code Labs related packages and modules"

```suggestion
    scope = "Maintain Red Code Labs related packages and modules.";
```
