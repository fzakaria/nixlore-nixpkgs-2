From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.path.splitRoot`: init
Date: Fri, 21 Jul 2023 09:59:19 +0000
Message-ID: <244358.rc1270494760@nixpkgs.nixlore.dev>
In-Reply-To: <244358.rc1268266262@nixpkgs.nixlore.dev>
References: <244358@nixpkgs.nixlore.dev> <244358.rc1268266262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244358#discussion_r1270494760
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -271,6 +271,46 @@ in /* No rec! Add dependencies on this file at the top. */ {
> [...]
>          joinRelPath components;
>  
> +  /*
> +  Split the filesystem root from a path.
> +  The result is an attribute set with these attributes:
> +
> +  - `root`: The filesystem root of the path, meaning that this directory has no parent directory.
> +  - `subpath`: The normalised subpath string that leads to the given path from the filesystem root, see `lib.path.subpath.normalise`

> me: True, it's not _necessary_ for everyone to

Looks like this comment got stuck in an unsubmitted review. There wasn't a point to be made anymore...
Also very odd that github will render it as part of a conversation as if it was visible all this time??
