From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hardened NixOS profile renders external mouse and keyboard unusable
Date: Sun, 27 Feb 2022 18:07:04 +0000
Message-ID: <161964.c1053634181@nixpkgs.nixlore.dev>
In-Reply-To: <161964@nixpkgs.nixlore.dev>
References: <161964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161964#issuecomment-1053634181
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm Thanks for your contributions to NixOS and the excellent advice!  I've identified the following modules being loaded when the keyboard is plugged in:
```
hid_generic
usbhid
hid
```

Will reapply the profile and hee if it's working.
