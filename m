From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Sun, 19 Sep 2021 14:50:25 +0000
Message-ID: <102547.c922485945@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-922485945
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On unstable. No audio in Firefox or Chromium. Pipewire 0.3.34. In pavucontrol everything seems normal to me — I have the devices I expect and the profiles I expect. When Firefox is supposed to be playing audio, I don't see it in pavucontrol's playback tab. Help? Firefox 92.0.2 installed using home-manager. With 0.3.33 I had no such issue.

Still the case with 0.3.35 :cry: 

Same with Chromium.

```
Sep 19 21:28:59 mightyiam-desktop pipewire-media-session[2992]: GetManagedObjects() failed: org.freedesktop.DBus.Error.ServiceUnknown
Sep 19 21:29:40 mightyiam-desktop pipewire-pulse[3307]: stream 0x559344832b60: error wrong resource type/version
Sep 19 21:29:40 mightyiam-desktop pipewire-pulse[3307]: client 0x5593447b4650 [PulseAudio Volume Control]: ERROR command:-1 (invalid) tag:18 error:25 (Input/output error)
Sep 19 21:29:40 mightyiam-desktop pipewire-pulse[3307]: stream 0x55934483def0: error wrong resource type/version
Sep 19 21:29:40 mightyiam-desktop pipewire-pulse[3307]: client 0x5593447b4650 [PulseAudio Volume Control]: ERROR command:-1 (invalid) tag:19 error:25 (Input/output error)
Sep 19 21:30:24 mightyiam-desktop pipewire-pulse[3307]: stream 0x55934487af00: error wrong resource type/version
Sep 19 21:30:24 mightyiam-desktop pipewire-pulse[3307]: client 0x559344836c10 [Firefox]: ERROR command:-1 (invalid) tag:5 error:25 (Input/output error)
Sep 19 21:33:51 mightyiam-desktop pipewire-pulse[3307]: stream 0x559344c5ac50: error wrong resource type/version
Sep 19 21:33:51 mightyiam-desktop pipewire-pulse[3307]: client 0x5593447fbc70 [Chromium]: ERROR command:-1 (invalid) tag:2 error:25 (Input/output error)
Sep 19 21:33:58 mightyiam-desktop pipewire-pulse[3307]: stream 0x559344c1e700: error wrong resource type/version
Sep 19 21:33:58 mightyiam-desktop pipewire-pulse[3307]: client 0x559344c358f0 [PulseAudio Volume Control]: ERROR command:-1 (invalid) tag:18 error:25 (Input/output error)
Sep 19 21:33:58 mightyiam-desktop pipewire-pulse[3307]: stream 0x559344c52b00: error wrong resource type/version
Sep 19 21:33:58 mightyiam-desktop pipewire-pulse[3307]: client 0x559344c358f0 [PulseAudio Volume Control]: ERROR command:-1 (invalid) tag:19 error:25 (Input/output error)
```

Is this a good clue to anyone?
