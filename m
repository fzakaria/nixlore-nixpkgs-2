From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: translate manpages to mdoc
Date: Tue, 31 Jan 2023 18:48:27 +0000
Message-ID: <213256.rc1092347075@nixpkgs.nixlore.dev>
In-Reply-To: <213256.rc1091835992@nixpkgs.nixlore.dev>
References: <213256@nixpkgs.nixlore.dev> <213256.rc1091835992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213256#discussion_r1092347075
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

dunno, that feels a bit odd. we'd associate Fl more with option *definitions* that their uses. the docbook pages used effectively `Ic`, which also seems kind of wrong since it's not even a full command (or even a command name).
