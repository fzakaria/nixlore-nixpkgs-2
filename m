From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Easier avahi/geoclue/libsecret disabling
Date: Fri, 03 Dec 2021 08:48:11 +0000
Message-ID: <148257.rc761745436@nixpkgs.nixlore.dev>
In-Reply-To: <148257.rc761532993@nixpkgs.nixlore.dev>
References: <148257@nixpkgs.nixlore.dev> <148257.rc761532993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148257#discussion_r761745436
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
> @@ -15,7 +15,6 @@
>  , sendEmailSupport
>  , darwin
>  , nixosTests
> -, withLibsecret ? false
>  , pkg-config, glib, libsecret

I put `libsecret?null` in there (that's what's also common for other packages), and placed a comment into the commit. If I should add something more, please tell me what would be appropriate.
