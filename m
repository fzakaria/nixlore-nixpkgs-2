From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyudev: depend on udev instead of systemd
Date: Thu, 24 Mar 2022 09:10:27 +0000
Message-ID: <161012.c1077399358@nixpkgs.nixlore.dev>
In-Reply-To: <161012@nixpkgs.nixlore.dev>
References: <161012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161012#issuecomment-1077399358
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated and re-titled.

I have verified that this evaluates, builds, and that the trackpad utilities no longer crash as they did when the expression simply omitted any source for `libudev.so`.  However, the machine I am sitting at right now has no trackpad, so I get the expected

```
$ /nix/store/zqrsamnlna369gm795vwdcwsba9s4kmp-libinput-1.19.3-bin/libexec/libinput/libinput-measure-fuzz
Unable to find a touch device.
```

I will double-check this using a laptop (which has a libinput-compatible trackpad) tomorrow.
