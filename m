From: "chpatrick" <chpatrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-flashback: add option to remove gnome-panel, auto-generate wmName
Date: Sun, 02 May 2021 21:00:54 +0000
Message-ID: <113957.c830871177@nixpkgs.nixlore.dev>
In-Reply-To: <113957@nixpkgs.nixlore.dev>
References: <113957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113957#issuecomment-830871177
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar I'm not sure what the exact thing is, but the WM doesn't seem to start. The systemd unit we use in the `gnome-flashback` is now in a directory instead of a file. I changed `cp` to copy the `service.conf` file inside, but I don't know if that's actually correct.
