From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: translate manpages to mdoc
Date: Sun, 29 Jan 2023 12:31:51 +0000
Message-ID: <213256.rc1089948111@nixpkgs.nixlore.dev>
In-Reply-To: <213256.rc1089920131@nixpkgs.nixlore.dev>
References: <213256@nixpkgs.nixlore.dev> <213256.rc1089920131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213256#discussion_r1089948111
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/man-nixos-option.8 b/nixos/doc/manual/man-nixos-option.8
> @@ -0,0 +1,99 @@
> [...]
> +When the option name is not an option, the command prints the list of attributes
> +contained in the attribute set.
> +.
> +.
> +.
> +.Sh OPTIONS
> +.Bl -tag -width indent
> +.It Fl r | -recursive

yeah, we only just noticed that when we originally tried to keep the commas we simply did it wrong. going to change it back.
