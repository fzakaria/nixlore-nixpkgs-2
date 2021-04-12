From: "necessarily-equal" <necessarily-equal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unvanquished: init at 0.52.0
Date: Mon, 12 Apr 2021 20:45:58 +0000
Message-ID: <118921.rc611942481@nixpkgs.nixlore.dev>
In-Reply-To: <118921.rc611218666@nixpkgs.nixlore.dev>
References: <118921@nixpkgs.nixlore.dev> <118921.rc611218666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118921#discussion_r611942481
X-GitHub-Login: necessarily-equal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/unvanquished/net.unvanquished.Unvanquished.desktop b/pkgs/games/unvanquished/net.unvanquished.Unvanquished.desktop
> @@ -0,0 +1,11 @@
> +[Desktop Entry]

makeDesktopItem doesn't support all the attributes this desktop file use. I could add support for the missing ones, but I must say I don't really get the point. Are package maintainers supposed to translate the desktop file manually so nix can translate them back, and keep them in sync with upstream by hand?
