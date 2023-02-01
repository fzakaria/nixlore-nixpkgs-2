From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: translate manpages to mdoc
Date: Wed, 01 Feb 2023 16:17:49 +0000
Message-ID: <213256.rc1093445567@nixpkgs.nixlore.dev>
In-Reply-To: <213256.rc1091835992@nixpkgs.nixlore.dev>
References: <213256@nixpkgs.nixlore.dev> <213256.rc1091835992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213256#discussion_r1093445567
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/manpages/nixos-rebuild.8 b/nixos/doc/manual/manpages/nixos-rebuild.8
> @@ -0,0 +1,454 @@
> [...]
> +.Nm
> +(usually root) to be configured as a trusted user in the Nix daemon. This can be
> +achieved by using the
> +.Ql nix.settings.trusted-users
> +NixOS option. Examples values for that option are described in the
> +.Dq Remote builds
> +chapter in the Nix manual, (i.e.
> +.Ql --builders \(dqssh://bigbrother x86_64-linux\(dq Ns

our reasoning was that `Fl` is for defining flags to the *current* program and for marking flags that may have been passed to the *current* program in free text, eg `if --fast is passed` would get an Fl in nixos-rebuild.8. will try to put together a readme that details what we went with.
