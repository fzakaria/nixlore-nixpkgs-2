From: "jbcrail" <jbcrail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zydis: init at 3.1.0
Date: Sun, 24 Jan 2021 04:34:41 +0000
Message-ID: <110642.rc563236120@nixpkgs.nixlore.dev>
In-Reply-To: <110642.rc563219329@nixpkgs.nixlore.dev>
References: <110642@nixpkgs.nixlore.dev> <110642.rc563219329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110642#discussion_r563236120
X-GitHub-Login: jbcrail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29702,4 +29702,6 @@ in
>    lc3tools = callPackage ../development/tools/lc3tools {};
>  
>    zktree = callPackage ../applications/misc/zktree {};
> +
> +  zydis = callPackage ../development/libraries/zydis {};

Thanks, I moved this to `development/tools` instead.
