From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom screen sharing on Gnome wayland
Date: Sun, 10 Jan 2021 06:21:54 +0000
Message-ID: <107233.c757424877@nixpkgs.nixlore.dev>
In-Reply-To: <107233@nixpkgs.nixlore.dev>
References: <107233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107233#issuecomment-757424877
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In `~/.config/zoomus.conf`, make sure this line exists:

```
enableWaylandShare=true
```

Zoom uses mutter's screenshot protocol to do this, so it's not very efficient and can only share the entire desktop, not individual windows.
