From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Quote variable references
Date: Tue, 09 Nov 2021 10:55:13 +0000
Message-ID: <144838.rc745502886@nixpkgs.nixlore.dev>
In-Reply-To: <144838.rc744892948@nixpkgs.nixlore.dev>
References: <144838@nixpkgs.nixlore.dev> <144838.rc744892948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144838#discussion_r745502886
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

It's really a matter of personal taste. I personally think it's indicative of the intent. I'm happy to merge without it.
