From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doublecmd: init at 1.0.2
Date: Mon, 03 Jan 2022 14:53:13 +0000
Message-ID: <153228.rc777522507@nixpkgs.nixlore.dev>
In-Reply-To: <153228.rc777471553@nixpkgs.nixlore.dev>
References: <153228@nixpkgs.nixlore.dev> <153228.rc777471553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153228#discussion_r777522507
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/double-commander/default.nix b/pkgs/applications/misc/double-commander/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +    fpc
> +    lazarus
> +    which
> +    autoPatchelfHook
> +  ];
> +
> +  buildInputs = [
> +    gtk2

Yes, but there is a difference between adding new software and maintaining software we already have packaged. If upstream offers no alternative to `gtk2` it implies the software isn't maintained... but as you have said upstream **does** offer alternative builds ... so I guess this is not as bad as I assumed.

One correction though... `gtk2` isn't just old, it is unmaintained. So can you please try to build with `qt` so we don't add more **direct** dependencies on `gtk2`?
