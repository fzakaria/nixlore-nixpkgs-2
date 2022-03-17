From: "lockejan" <lockejan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-team: init at 1.7.0
Date: Thu, 17 Mar 2022 06:10:55 +0000
Message-ID: <164372.rc828783326@nixpkgs.nixlore.dev>
In-Reply-To: <164372.rc827906913@nixpkgs.nixlore.dev>
References: <164372@nixpkgs.nixlore.dev> <164372.rc827906913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164372#discussion_r828783326
X-GitHub-Login: lockejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-team/default.nix b/pkgs/applications/version-management/git-and-tools/git-team/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "0nl5j64b61jw4bkf29y51svjbndmqqrqx96yaip4vjzj2dx9ywm4";
> +  };
> +
> +  vendorSha256 = null;
> +
> +  proxyVendor = true;
> +

I updated default.nix accordingly and could just move on, but I don't just want to do stuff I don't fully understand. If you can give an explanation or point me into the right direction, that would be great.

There's version pinning go.mod plus the revision. So why is it better?
The only reason I can think of is I integrity of all deps🤔
