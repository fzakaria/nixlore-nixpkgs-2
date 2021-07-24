From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Sat, 24 Jul 2021 06:12:44 +0000
Message-ID: <130380.c886006671@nixpkgs.nixlore.dev>
In-Reply-To: <130380@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#issuecomment-886006671
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> should these 2 issues get fixed or is it expected?
> is cmake not needed when there is meson and ninja?

Will be okay if any one of `libmutter-6` (mutter 3.36) and `libmutter-7` (mutter 3.38) presents, I will try to bump mutter to 3.38 and see if everything builds. According to their [debian/control](https://github.com/elementary/greeter/blob/deb-packaging/debian/control) file, I think CMAKE is not required to build `elementary-greeter`.

Update: `mutter338` seems to work, will do the upgrade later. Maybe also bump `gnome-settings-daemon336` to 338.

Update 2: Done, please help test the upgrade!
