From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: Add `/run/opengl-driver` to bubblewrap bind mounts
Date: Mon, 28 Dec 2020 23:26:45 +0000
Message-ID: <107486.c751894811@nixpkgs.nixlore.dev>
In-Reply-To: <107486@nixpkgs.nixlore.dev>
References: <107486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107486#issuecomment-751894811
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After 2.5h compilation process, I can confirm this fixes my issues on Intel graphics, at least.

The following works fine and results in no error output when visiting my previous test case sites of Facebook, Messenger, and Hangouts.

```
WEBKIT_DISABLE_COMPOSITING_MODE=0 epiphany
```
