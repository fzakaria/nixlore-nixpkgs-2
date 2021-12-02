From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pantheon: manage user session with systemd
Date: Thu, 02 Dec 2021 01:35:54 +0000
Message-ID: <140429.rc760698765@nixpkgs.nixlore.dev>
In-Reply-To: <140429.patch.7522f97cbef2@nixpkgs.nixlore.dev>
References: <140429@nixpkgs.nixlore.dev> <140429.patch.7522f97cbef2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140429#discussion_r760698765
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/pantheon/desktop/elementary-session-settings/default.nix b/pkgs/desktops/pantheon/desktop/elementary-session-settings/default.nix
> @@ -71,7 +72,7 @@ let
>      export XDG_DATA_DIRS=@out@/share:$XDG_DATA_DIRS
>  
>      # Start pantheon session. Keep in sync with upstream

maybe add a link where upstream has it defined?
