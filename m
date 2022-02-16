From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distrobox: init at 1.2.13
Date: Wed, 16 Feb 2022 02:31:17 +0000
Message-ID: <160251.rc807482078@nixpkgs.nixlore.dev>
In-Reply-To: <160251.rc807480166@nixpkgs.nixlore.dev>
References: <160251@nixpkgs.nixlore.dev> <160251.rc807480166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160251#discussion_r807482078
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/distrobox/default.nix b/pkgs/applications/virtualization/distrobox/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    install -D -m 0755 distrobox $out/bin/distrobox
> +    install -D -m 0755 distrobox-export $out/bin/distrobox-export
> +    install -D -m 0755 distrobox-create $out/bin/distrobox-create
> +    install -D -m 0755 distrobox-init $out/bin/distrobox-init
> +    install -D -m 0755 distrobox-list $out/bin/distrobox-list
> +    install -D -m 0755 distrobox-rm $out/bin/distrobox-rm
> +    install -D -m 0755 distrobox-enter $out/bin/distrobox-enter
> +    install -D -m 0755 distrobox-enter $out/bin/distrobox-enter

Hello! Thx for the review.
Could u elaborate on this for loop thing? Tho I think I got it, I'll try.
