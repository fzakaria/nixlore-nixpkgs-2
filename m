From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update vcsh to 2.x
Date: Sun, 05 Sep 2021 01:58:09 +0000
Message-ID: <136720.rc702351293@nixpkgs.nixlore.dev>
In-Reply-To: <136720.patch.074ef76e99b3@nixpkgs.nixlore.dev>
References: <136720@nixpkgs.nixlore.dev> <136720.patch.074ef76e99b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136720#discussion_r702351293
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/vcsh/default.nix b/pkgs/applications/version-management/vcsh/default.nix
> @@ -1,26 +1,42 @@
> [...]
>  
>    meta = with lib; {
>      description = "Version Control System for $HOME";
>      homepage = "https://github.com/RichiH/vcsh";
> +    changelog = "https://github.com/RichiH/vcsh/blob/v${version}/changelog";
>      license = licenses.gpl2Plus;
> -    maintainers = with maintainers; [ ttuegel ];
> +    maintainers = with maintainers; [ ttuegel, alerque ];

```suggestion
    maintainers = with maintainers; [ ttuegel alerque ];
```
