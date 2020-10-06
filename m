From: "hazel-ocean" <hazel-ocean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon Desktop Environment: Gala crashes when logging in when using a device with a touchscreen
Date: Tue, 06 Oct 2020 06:03:46 +0000
Message-ID: <99674.c704048847@nixpkgs.nixlore.dev>
In-Reply-To: <99674@nixpkgs.nixlore.dev>
References: <99674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99674#issuecomment-704048847
X-GitHub-Login: hazel-ocean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's also very likely that I'm not reading the output of `journalctl` correctly 😅. I'm uploading the output of the `journalctl` for one of these crashed sessions after a reboot as well as my nix configuration. It's probably a lot to throw at you, but hopefully minimal enough that it's not too much noise. If there's something that'll be more helpful I'm happy to do that.

On another look at the output it seems there's a number of things going wrong with failed asserts including the original missing `'display'` key. I'm really out of my depth as I've never debugged the Pantheon or Gnome stacks before. Like 1581 should be the missing `'display'` key, I'm hesitant to say more or I might point you in the wrong direction.

[journal.txt](https://github.com/NixOS/nixpkgs/files/5331672/journal.txt)

Here's my NixOS configuration. It's pretty close to vanilla so hopefully not too much.
[configuration.nix.txt](https://github.com/NixOS/nixpkgs/files/5331676/configuration.nix.txt)
[hardware-configuration.nix.txt](https://github.com/NixOS/nixpkgs/files/5331677/hardware-configuration.nix.txt)

Let me know how else I can help and I'll do my best 😃
