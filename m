From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poke: init at 1.0
Date: Mon, 01 Mar 2021 02:00:21 +0000
Message-ID: <114523.rc584404632@nixpkgs.nixlore.dev>
In-Reply-To: <114523.rc584223222@nixpkgs.nixlore.dev>
References: <114523@nixpkgs.nixlore.dev> <114523.rc584223222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114523#discussion_r584404632
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/poke/default.nix b/pkgs/applications/editors/poke/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ metadark ];
> +    platforms = platforms.unix;
> +  };
> +}
> +
> +# TODO: Enable guiSupport by default once it's more than just a stub
> +# TODO: Add nbdSupport, requires packaging libndb

Oh nice! I'm just heading out now to pick up some things, but I'll be back in ~30min - 1hr to try it out :smile:
