From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gtk settings not respected in plasma wayland session
Date: Sun, 16 Jan 2022 19:57:28 +0000
Message-ID: <152914.c1013941501@nixpkgs.nixlore.dev>
In-Reply-To: <152914@nixpkgs.nixlore.dev>
References: <152914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152914#issuecomment-1013941501
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is probably better to open a separate issue about GTK 3-based apps.
And for Firefox, do you perhaps set `GTK_USE_PORTAL=1`? With that enabled, the file chooser will be displayed by a different process, which might be running in a scope that does not include your session’s environment.
