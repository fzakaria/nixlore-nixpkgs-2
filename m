From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacsWithPackages: fix logic of adding EMACSNATIVELOADPATH
Date: Fri, 25 Aug 2023 12:27:31 +0000
Message-ID: <251285.rc1305597407@nixpkgs.nixlore.dev>
In-Reply-To: <251285.rc1305593139@nixpkgs.nixlore.dev>
References: <251285@nixpkgs.nixlore.dev> <251285.rc1305593139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251285#discussion_r1305597407
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/emacs/wrapper.sh b/pkgs/build-support/emacs/wrapper.sh
> @@ -23,6 +23,11 @@ else
>      newLoadPath+=("")
>  fi
>  
> +# NOTE: Even though we treat EMACSNATIVELOADPATH like EMACSLOADPATH in

This comment has nothing to do with that bug fix.  They serve different purpose.  I do not think merging them is a good idea.
