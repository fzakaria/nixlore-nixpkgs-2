From: "elvetemedve" <elvetemedve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jellyfin: update breaking ffmpeg transcoding
Date: Fri, 28 Jan 2022 15:59:22 +0000
Message-ID: <103218.c1024356262@nixpkgs.nixlore.dev>
In-Reply-To: <103218@nixpkgs.nixlore.dev>
References: <103218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103218#issuecomment-1024356262
X-GitHub-Login: elvetemedve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This problem still exists in Nixos 21.11. Though the path to `ffmpeg` executable is correct in the config file `/var/lib/jellyfin/config/encoding.xml`, the configuration could be overridden via the web UI, which won't be changed during a version upgrade.
