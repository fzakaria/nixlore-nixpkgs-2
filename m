From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce.thunar: 4.16.8 -> 4.16.9
Date: Tue, 14 Sep 2021 07:37:31 +0000
Message-ID: <137711.r753580749@nixpkgs.nixlore.dev>
In-Reply-To: <137711@nixpkgs.nixlore.dev>
References: <137711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137711#pullrequestreview-753580749
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am testing this on Pantheon with nixpkgs-review, it builds and runs. basic functionality also works (i.e. able to list files, delete files, create folders, etc) I noticed that I cannot do some configuration on thunar (i.e. when I open the 'preferences' window and try to do some changes, the changes are not applied), and I got this message:
```
thunar-WARNING **: 15:30:15.689: Name 'org.freedesktop.FileManager1' lost on the message dbus.
```
I also tested the 4.16.8 thunar and the issue is also there, probably no need to block this from merging. Maybe just wait for a XFCE user to test this, I am not sure if this app is expected to be run on other desktops.

https://user-images.githubusercontent.com/20080233/133215428-fb9adbdf-bf5c-4cc6-b95e-ce5d3d0db8d1.png
