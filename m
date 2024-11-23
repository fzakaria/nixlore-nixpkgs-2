From: "rhasselbaum" <rhasselbaum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Formally deprecate `boot.loader.raspberryPi`
Date: Sat, 23 Nov 2024 17:23:50 +0000
Message-ID: <241534.c2495548062@nixpkgs.nixlore.dev>
In-Reply-To: <241534@nixpkgs.nixlore.dev>
References: <241534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241534#issuecomment-2495548062
X-GitHub-Login: rhasselbaum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all. I reached this issue after trying to update my Pi 4 and got the failed assertion with "The raspberryPi boot loader has been removed" message.

I've read through the issue, but I don't quite follow the migration path. I'm not using hardware overlays today and don't know how they work. Currently, I've got this in my config, which is needed for sound:

```
  boot.loader.raspberryPi.firmwareConfig = ''
    dtparam=audio=on
    hdmi_ignore_edid_audio=1
  '';
```

Could someone help me understand the recommended equivalent?
