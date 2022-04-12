From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Tue, 12 Apr 2022 21:35:33 +0000
Message-ID: <161788.c1097242949@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1097242949
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (@vlinkz) Do you know who I'd need to talk to to make that happen?

Maybe cc @Artturin?

<hr>

Booted the gnome ISO up in a VM, Things found:

- network took a while to initialize, so calamares started up before network, is complaining about the lack of network and not letting me proceed even though it's now up.

- restarting calamares and continuing, the sidebar colors look pretty bad/out of place? maybe some shadow or an outline would make it look less crude.

- `Toggle log` → `Toggle logs`

- `Toggle log` does not show any logs about the actual install for me, just calamares:
```
=== START CALAMARES 3.2.54
2022-04-12 - 21:16:04 [1]: OsproberEntryList PartUtils::runOsprober(DeviceModel*)
    ERROR: os-prober cannot start. 
```
- after restarting, there are two generations just there without me having booted even once?

- all booted up now, i only have a hebrew layout so I can't log in without switching to a TTY? I didn't touch the keyboard settings in the installer since it set them for me based on my timezone. OSK doesn't help.
![GDM login screen with OSK enabled showing the Hebrew alphabet, emojis, numbers and no English switch](https://user-images.githubusercontent.com/25263210/163058299-dc080db0-ab4b-4635-8df5-57a23f81dbc7.png)
