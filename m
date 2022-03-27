From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracker-miners, gnome-music: add some gstreamer plugins
Date: Sun, 27 Mar 2022 11:26:45 +0000
Message-ID: <165923.c1079909951@nixpkgs.nixlore.dev>
In-Reply-To: <165923@nixpkgs.nixlore.dev>
References: <165923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165923#issuecomment-1079909951
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran reset manully and now m4a files are detected. It seems the service has some problems. 

```
$ systemctl --user status tracker-extract-3.service 
○ tracker-extract-3.service - Tracker metadata extractor
     Loaded: loaded (/etc/systemd/user/tracker-extract-3.service; linked-runtim>
     Active: inactive (dead)

 PC systemd[1417]: Starting Tracker metadata extractor...
 PC systemd[1417]: Started Tracker metadata extractor.
```

I'm confused if it always works. The extract command requires this change for m4a files. But I don't know if it's required for index.
