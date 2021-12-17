From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Added maintainers for Red Code Labs packages
Date: Fri, 17 Dec 2021 00:41:57 +0000
Message-ID: <151030.rc771016474@nixpkgs.nixlore.dev>
In-Reply-To: <151030.patch.5bf0d091e11d@nixpkgs.nixlore.dev>
References: <151030@nixpkgs.nixlore.dev> <151030.patch.5bf0d091e11d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151030#discussion_r771016474
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gosh/default.nix b/pkgs/tools/security/gosh/default.nix
> @@ -26,6 +26,6 @@ buildGoModule rec {
>      description = "Reverse/bind shell generator";
>      homepage = "https://github.com/redcode-labs/GoSH";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ fab ];
> +    maintainers = with maintainers; [ fab unrooted wr0belj wintrmvte ];

```suggestion
    maintainers = with maintainers; [ fab ] ++ teams.redcodelabs.members;
```

And same for other packages, otherwise there is actually no need to add a team in maintainers/team-list.nix :-)
