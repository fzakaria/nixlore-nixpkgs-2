From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Tue, 17 Aug 2021 09:26:41 +0000
Message-ID: <130380.c900139747@nixpkgs.nixlore.dev>
In-Reply-To: <130380@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#issuecomment-900139747
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce the locking issue on a live environment using gnome-boxes, locking should work after installation.

For translations, I guess language and region is not correctly set by the installer. By setting Deutsch and Deutschland manually in `switchboard-plug-locale` and re-login the issue can be resolved.

Screenshots
https://user-images.githubusercontent.com/20080233/129699034-6587ac83-35b1-4ce1-bc79-3af2d1a10e73.png

https://user-images.githubusercontent.com/20080233/129700147-9af745a7-fe1f-4347-91e4-a81f51c8c88d.png

Update: Just found this https://github.com/elementary/installer/issues/533
