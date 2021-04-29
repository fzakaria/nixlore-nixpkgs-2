From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recapp: init at 1.1.1
Date: Thu, 29 Apr 2021 19:25:17 +0000
Message-ID: <121182.c829525511@nixpkgs.nixlore.dev>
In-Reply-To: <121182@nixpkgs.nixlore.dev>
References: <121182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121182#issuecomment-829525511
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda thanks for packaging it!

For some reason, it does not look like in the screenshots.

![Screenshot from 2021-04-29 21-13-18](https://user-images.githubusercontent.com/91113/116606172-9ea3ee80-a930-11eb-838c-94b2bd9c0f92.png)

The option "record window" and "record microphone" is missing.

Maybe it does only work properly on GNOME and not on Pantheon desktop? Or maybe because i run it in a nix-shell?

When i click the "record selection" button, i get this error:

```
/nix/store/68c5b0h2w2ab57sbas1b4m073ik8hlm5-bash-4.4-p23/bin/sh: slop: command not found
Traceback (most recent call last):
  File "/nix/store/7j22c5swgsrdw6gr8kkwx90gimwb5gji-recapp-1.1.1/share/recapp/recapp/window.py", line 198, in on__select_area_button_clicked
    on__select_area(self)
  File "/nix/store/7j22c5swgsrdw6gr8kkwx90gimwb5gji-recapp-1.1.1/share/recapp/recapp/rec.py", line 103, in on__select_area
    if not listCoor[0] or not listCoor[1]:
IndexError: list index out of range
```

---

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.109, NixOS, 20.09.3786.a7ff7a57c96 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"home-manager-20.09, nixos-20.09.3786.a7ff7a57c96, nixos-hardware, nixos-unstable-21.05pre282015.a73020b2a15"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
