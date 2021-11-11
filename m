From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add support for Plasma Mobile
Date: Thu, 11 Nov 2021 21:59:49 +0000
Message-ID: <121345.c966655561@nixpkgs.nixlore.dev>
In-Reply-To: <121345@nixpkgs.nixlore.dev>
References: <121345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121345#issuecomment-966655561
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested with this configuration: https://github.com/Mindavi/pinephone-nixos-config/commit/122413a5246ae6673f5f50a57ad0ba6367034067

In general, seems to work ok. I can now properly login, sddm seems to work fine. It builds on the pinephone (everything that was not substituted from the cache, that is).

I did see the keyboard crash, but I don't expect this is related to packaging. In general it seems to work ok, so not sure why it crashed sometimes.

- Using kasts, I verified that audio is working (after changing audio settings).
- Flashlight does not seem to be working (not sure if related to packaging here).
- For some reason, the green notification led does not go out after booting
- Looks a lot more 'mobile' than gnome that I was running on it before
- Bootup time ~2 mins or so
- King's Cross (terminal emulator) looks slightly weird (letters far apart), may be an issue with King's Cross itself
- Brightness settings work
- Battery indicator works
- Wifi indicator works
- Settings app works
- In general, icons in apps are working
- Auto-rotate works

Have not looked at the code otherwise.
