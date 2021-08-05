From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Luarocks pyupdater
Date: Thu, 05 Aug 2021 18:33:51 +0000
Message-ID: <132473.rc683696856@nixpkgs.nixlore.dev>
In-Reply-To: <132473.rc683422528@nixpkgs.nixlore.dev>
References: <132473@nixpkgs.nixlore.dev> <132473.rc683422528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132473#discussion_r683696856
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/pluginupdate.py b/maintainers/scripts/pluginupdate.py
> @@ -195,21 +203,46 @@ def __init__(
>          name: str,
>          root: Path,
>          get_plugins: str,
> +        # TODO modifier pour accepter un plugin

I removed the comment. I think generate_nix should be a member of Editor,  as is done here. I've kept the argument to minimize changes.
