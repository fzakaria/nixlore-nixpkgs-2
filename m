From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: enable native-comp
Date: Thu, 18 Aug 2022 12:44:59 +0000
Message-ID: <176780.rc949087552@nixpkgs.nixlore.dev>
In-Reply-To: <176780.rc947914416@nixpkgs.nixlore.dev>
References: <176780@nixpkgs.nixlore.dev> <176780.rc947914416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176780#discussion_r949087552
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/site-start.el b/pkgs/applications/editors/emacs/site-start.el
> @@ -53,6 +53,9 @@ least specific (the system profile)"
>                          (nix--profile-paths))
>                  native-comp-eln-load-path)))
>  
> +;;; Disable asynchronously deferred native-comp by default
> +(setq native-comp-deferred-compilation nil)

Regarding upstream's default, one may argue that upstream does not enable native-comp by default. However, since this change is mentioned in the release notes, it should be fine.

@lheckemann What you suggested has been done.
