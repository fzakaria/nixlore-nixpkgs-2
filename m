From: "lockejan" <lockejan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-team: init at 1.7.0
Date: Thu, 17 Mar 2022 07:55:35 +0000
Message-ID: <164372.rc828839005@nixpkgs.nixlore.dev>
In-Reply-To: <164372.rc827906913@nixpkgs.nixlore.dev>
References: <164372@nixpkgs.nixlore.dev> <164372.rc827906913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164372#discussion_r828839005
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

Well yes, but I still don't fully understand why vendorSha256 is needed to guarantee a reproducible build, because there is also the hash of the revision.🤔
I was hoping for an easy explanation or link why that is.
