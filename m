From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinentry: remove multiple outputs
Date: Mon, 15 Jan 2024 07:34:38 +0000
Message-ID: <133542.rc1452009728@nixpkgs.nixlore.dev>
In-Reply-To: <133542.rc688077869@nixpkgs.nixlore.dev>
References: <133542@nixpkgs.nixlore.dev> <133542.rc688077869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133542#discussion_r1452009728
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pinentry/default.nix b/pkgs/tools/security/pinentry/default.nix
> @@ -1,103 +1,90 @@
> [...]
> -    platforms = platforms.all;
> -    longDescription = ''
> -      Pinentry provides a console and (optional) GTK and Qt GUIs allowing users
> -      to enter a passphrase when `gpg' or `gpg2' is run and needs it.
> -    '';
> -    maintainers = with maintainers; [ ttuegel fpletz ];
> -  };
> +{

Just rebased this PR and will work on an override-able solution. Thanks for the pointers.
