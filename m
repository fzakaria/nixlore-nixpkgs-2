From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome builtin screenshot tries to write a file with null filename
Date: Mon, 03 Aug 2020 14:05:20 +0000
Message-ID: <94130.c668041686@nixpkgs.nixlore.dev>
In-Reply-To: <94130@nixpkgs.nixlore.dev>
References: <94130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94130#issuecomment-668041686
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

im not sure how xdg is supposed to work in that regard but running 
```
$  xdg-user-dir PICTURES
/home/mog/Pictures
```
and the file

```
more ~/.config/user-dirs.dirs
XDG_DESKTOP_DIR=$HOME
XDG_DOCUMENTS_DIR=$HOME/sync/docs
XDG_DOWNLOAD_DIR=$HOME/downloads
XDG_MUSIC_DIR=$HOME/sync/global/music
XDG_PICTURES_DIR=$HOME/Pictures
XDG_PUBLICSHARE_DIR=$HOME/public
XDG_TEMPLATES_DIR=$HOME/sync/global
XDG_VIDEOS_DIR=$HOME/sync/towatch
```

seems to be populated correctly as well.
