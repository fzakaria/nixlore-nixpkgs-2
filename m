From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: Clarify how to provide technical details/metadata
Date: Wed, 16 Oct 2024 18:40:27 +0000
Message-ID: <259880.rc1803621993@nixpkgs.nixlore.dev>
In-Reply-To: <259880.patch.9b31d7b7ea5c@nixpkgs.nixlore.dev>
References: <259880@nixpkgs.nixlore.dev> <259880.patch.9b31d7b7ea5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259880#discussion_r1803621993
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE.md b/.github/ISSUE_TEMPLATE.md
> @@ -8,4 +8,4 @@
>  
>  ## Technical details
>  
> -Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
> +Please replace this paragraph with the output of running `nix-shell -p nix-info --run "nix-info -m"`.

How about
```suggestion
<!-- Please insert the output of running `nix-shell -p nix-info --run "nix-info -m"` below this line -->
```
as a happy medium?
