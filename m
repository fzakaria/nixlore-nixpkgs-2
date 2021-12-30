From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-text-editor: init at 41.1
Date: Thu, 30 Dec 2021 18:55:39 +0000
Message-ID: <152739.r842008907@nixpkgs.nixlore.dev>
In-Reply-To: <152739@nixpkgs.nixlore.dev>
References: <152739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152739#pullrequestreview-842008907
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I had this on my to-do list for past two releases (https://github.com/NixOS/nixpkgs/projects/40).

---

On startup, I see the following in console:

```
(gnome-text-editor:123250): editor-preferences-spin-WARNING **: 18:52:40.042: Failed to locate schema org.gnome.TextEditor
```

Not sure if it is an issue.

It also does not seem to occur with [main branch](https://gitlab.gnome.org/GNOME/gnome-text-editor/-/commit/9710dd66fc791f29c1b037fc25d404fc53688ce6). **Edit:** bisected the fix to [aa2f5063cfa302f26710eea055faebd1b13651b9](https://gitlab.gnome.org/GNOME/gnome-text-editor/-/commit/aa2f5063cfa302f26710eea055faebd1b13651b9).
