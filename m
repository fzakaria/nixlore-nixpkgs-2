From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maubot: init at 0.1.1
Date: Sat, 22 May 2021 15:34:48 +0000
Message-ID: <123760.rc637417654@nixpkgs.nixlore.dev>
In-Reply-To: <123760.patch.92bed8334a50@nixpkgs.nixlore.dev>
References: <123760@nixpkgs.nixlore.dev> <123760.patch.92bed8334a50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123760#discussion_r637417654
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5271,6 +5271,8 @@ in {
>  
>    prompt_toolkit = callPackage ../development/python-modules/prompt_toolkit { };
>  
> +  prompt_toolkit1 = callPackage ../development/python-modules/prompt_toolkit/1.nix { };

```suggestion
  prompt-toolkit1 = callPackage ../development/python-modules/prompt_toolkit/1.nix { };
```

Normally it should be like this but I am not sure if that would be confusing if the normal version is the other way around.
