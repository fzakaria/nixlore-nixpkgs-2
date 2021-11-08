From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Quote variable references
Date: Mon, 08 Nov 2021 16:29:02 +0000
Message-ID: <144838.rc744892948@nixpkgs.nixlore.dev>
In-Reply-To: <144838.patch.9fea11579f48@nixpkgs.nixlore.dev>
References: <144838@nixpkgs.nixlore.dev> <144838.patch.9fea11579f48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144838#discussion_r744892948
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/wrapper-common/utils.bash b/pkgs/build-support/wrapper-common/utils.bash
> @@ -146,7 +146,7 @@ checkLinkType() {
>  # When building static-pie executables we cannot have rpath
>  # set. At least glibc requires rpath to be empty
>  filterRpathFlags() {
> -    local linkType=$1 ret="" i
> +    local linkType=$1 ret i

would you mind adding a declaration on a separate line with `-a` for ret. I think it makes it clearer that the variable is intended to be used as an array.
I have no idea what ret stands for, perhaps return?
