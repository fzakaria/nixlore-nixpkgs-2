From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] calls: 0.1.5 -> 0.2.0 with init of callaudiod and feedbackd
Date: Thu, 21 Jan 2021 21:33:43 +0000
Message-ID: <107681.c764955327@nixpkgs.nixlore.dev>
In-Reply-To: <107681@nixpkgs.nixlore.dev>
References: <107681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107681#issuecomment-764955327
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package builds and runs. Cant test the actual functionality.

![Screenshot from 2021-01-21 22-18-07](https://user-images.githubusercontent.com/91113/105414880-6194d580-5c38-11eb-8050-f9da2773132d.png)

One thing i noticed is that when i close it, the process still runs until i kill it with CTRL+C.

```
[nix-shell:~/.cache/nixpkgs-review/pr-107681]$ calls

(calls:27003): dbind-WARNING **: 22:18:50.186: Couldn't connect to accessibility bus: Failed to connect to socket /tmp/dbus-GXwHDL6PHu: Connection refused

(sm.puri.Calls:27003): Gtk-CRITICAL **: 22:18:50.276: gtk_application_uninhibit: assertion 'GTK_IS_APPLICATION (application)' failed

^C
```
