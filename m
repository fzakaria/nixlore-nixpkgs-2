From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giph: Init at 1.1.1
Date: Tue, 30 Mar 2021 06:59:16 +0000
Message-ID: <117960.rc603831091@nixpkgs.nixlore.dev>
In-Reply-To: <117960.rc603668847@nixpkgs.nixlore.dev>
References: <117960@nixpkgs.nixlore.dev> <117960.rc603668847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117960#discussion_r603831091
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/giph/default.nix b/pkgs/applications/video/giph/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    withSlop
> +    slop
> +  ++ lib.optional
> +    withNotify
> +    libnotify
> +  ++ lib.optional
> +    withPgrep
> +    procps;

Baesd on your PR, I just shouldn't specify them at all in the buildInputs?
Only import them in the first line?
