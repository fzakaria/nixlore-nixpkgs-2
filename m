From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maubot: init at 0.1.1
Date: Sat, 08 Jan 2022 16:45:29 +0000
Message-ID: <123760.rc780684888@nixpkgs.nixlore.dev>
In-Reply-To: <123760.rc637458561@nixpkgs.nixlore.dev>
References: <123760@nixpkgs.nixlore.dev> <123760.rc637458561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123760#discussion_r780684888
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5271,6 +5271,8 @@ in {
>  
>    prompt_toolkit = callPackage ../development/python-modules/prompt_toolkit { };
>  
> +  prompt_toolkit1 = callPackage ../development/python-modules/prompt_toolkit/1.nix { };

The dependency got removed in 0.2.0! https://github.com/maubot/maubot/releases/tag/v0.2.0
