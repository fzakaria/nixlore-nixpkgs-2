From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cherrytree: 0.99.49 -> 0.99.55
Date: Tue, 20 Jun 2023 19:06:49 +0000
Message-ID: <238668.rc1235713036@nixpkgs.nixlore.dev>
In-Reply-To: <238668.patch.86e708db72d4@nixpkgs.nixlore.dev>
References: <238668@nixpkgs.nixlore.dev> <238668.patch.86e708db72d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238668#discussion_r1235713036
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cherrytree/default.nix b/pkgs/applications/misc/cherrytree/default.nix
> @@ -14,17 +14,19 @@
> [...]
> +  version = "0.99.55";
>  
>    src = fetchFromGitHub {
>      owner = "giuspen";
>      repo = "cherrytree";
>      rev = version;
> -    sha256 = "sha256-p7kiOxy4o0RwmN3LFfLSpkz08KcYYMVxVAEUvAX1KEA=";
> +    sha256 = "sha256-1ytph2HTwIqVTD6+a5P1gvFG+2xsfZWRkmn7RpwuwKY=";

```suggestion
    hash = "sha256-1ytph2HTwIqVTD6+a5P1gvFG+2xsfZWRkmn7RpwuwKY=";
```
