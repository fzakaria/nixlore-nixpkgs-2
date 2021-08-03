From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Tue, 03 Aug 2021 02:44:40 +0000
Message-ID: <130380.c891472403@nixpkgs.nixlore.dev>
In-Reply-To: <130380@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#issuecomment-891472403
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We might not need PRETTY_NAME and upstream fix after this change #131967.

I will keep the branch used for the upstream PR but drop the patch here.

> I noticed that the display turns dark after some inactivity. My settings say it shouldn't do that and it worked before this update.

Sadly, also cannot reproduce. ~~Some probably related issue: https://github.com/elementary/gala/issues/903~~

Probably check whether the outputs of the following commands are changing or not:

```
$ gsettings get org.gnome.settings-daemon.plugins.power sleep-inactive-ac-timeout
$ gsettings get org.gnome.desktop.session idle-delay
```
