From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feeds: init at 0.16.1
Date: Thu, 17 Dec 2020 10:21:15 +0000
Message-ID: <92339.rc544974017@nixpkgs.nixlore.dev>
In-Reply-To: <92339.rc544933738@nixpkgs.nixlore.dev>
References: <92339@nixpkgs.nixlore.dev> <92339.rc544933738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92339#discussion_r544974017
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/feeds/default.nix b/pkgs/applications/networking/feedreaders/feeds/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +, glib
> +, gtk3
> +, libhandy
> +, webkitgtk
> +, python3
> +}:
> +let
> +  listparser = import ./listparser.nix {

Can you explain why it should go into `passthru`? I don't quite see how that's going to help with overriding.
