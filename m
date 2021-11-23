From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bikeshed: init at 3.3.2 & its dependencies
Date: Tue, 23 Nov 2021 12:54:07 +0000
Message-ID: <147036.rc755094982@nixpkgs.nixlore.dev>
In-Reply-To: <147036.rc754666157@nixpkgs.nixlore.dev>
References: <147036@nixpkgs.nixlore.dev> <147036.rc754666157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147036#discussion_r755094982
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.gitignore b/.gitignore
> @@ -3,7 +3,7 @@
>  .*.swp
>  .*.swo
>  .idea/
> -result
> +/result

Result dirs can be created in other places than the git root dir

Rename the result package dir to `python-result`
