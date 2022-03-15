From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapGAppsHook: use makeBinaryWrapper
Date: Tue, 15 Mar 2022 18:47:37 +0000
Message-ID: <164163.rc827307996@nixpkgs.nixlore.dev>
In-Reply-To: <164163.rc826445052@nixpkgs.nixlore.dev>
References: <164163@nixpkgs.nixlore.dev> <164163.rc826445052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164163#discussion_r827307996
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-binary-wrapper.sh b/pkgs/build-support/setup-hooks/make-binary-wrapper.sh
> @@ -33,6 +33,8 @@ assertExecutable() {
>  # To troubleshoot a binary wrapper after you compiled it,
>  # use the `strings` command or open the binary file in a text editor.
>  makeWrapper() {
> +    local NIX_CFLAGS_COMPILE NIX_CFLAGS_LINK
> +    unset NIX_CFLAGS_COMPILE NIX_CFLAGS_LINK

Please put this into the commit message.
