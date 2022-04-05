From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LightDM not following default shell
Date: Tue, 05 Apr 2022 02:22:48 +0000
Message-ID: <167091.c1088202630@nixpkgs.nixlore.dev>
In-Reply-To: <167091@nixpkgs.nixlore.dev>
References: <167091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167091#issuecomment-1088202630
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So g-s-d means gnome-settings-daemon here. elementary used to use a fork, but is it still the case?

We used to use an ubuntu-forked g-s-d 3.34 but since we don't use light-locker anymore the [blocker](https://github.com/elementary/greeter/issues/92#issuecomment-376215614) resolved itself. We are now using upstream g-s-d 3.38

> There is this repo with newer activity: https://github.com/elementary/settings-daemon

I think there is nothing to do with `pantheon.elementary-settings-daemon` here :thinking:
