From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] activitywatch: init at 0.12.2
Date: Thu, 11 May 2023 09:45:32 +0000
Message-ID: <202935.rc1190916913@nixpkgs.nixlore.dev>
In-Reply-To: <202935.rc1178275528@nixpkgs.nixlore.dev>
References: <202935@nixpkgs.nixlore.dev> <202935.rc1178275528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202935#discussion_r1190916913
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/activitywatch/wrapper.nix b/pkgs/applications/office/activitywatch/wrapper.nix
> @@ -0,0 +1,18 @@
> [...]
> +symlinkJoin {
> +  name = "activitywatch-${aw-server-rust.version}";
> +  paths = [
> +    aw-server-rust.out
> +    aw-qt.out
> +    aw-watcher-afk.out
> +    aw-watcher-window.out
> +  ] ++ (lib.forEach extraWatchers (p: p.out));

then so be it, sometimes it is easy and just works.
