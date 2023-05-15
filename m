From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ryujinx: SDL motion input doesn't work
Date: Mon, 15 May 2023 15:00:26 +0000
Message-ID: <230927.c1548033378@nixpkgs.nixlore.dev>
In-Reply-To: <230927@nixpkgs.nixlore.dev>
References: <230927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230927#issuecomment-1548033378
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

both have this part:

```
00:00:10.917 |I| Hid Configure: Configured Controller ProController to Player1
00:00:10.917 |I| GUI.WindowThread Hid SetupNpad: Connected Controller ProController to Player1
00:00:10.926 |S| HLE.OsThread.9 ServiceHid StartSixAxisSensor: Stubbed. {appletResourceUserId: 1 ; sixAxisSensorHandle: 131075}
```

which is the only part that pops out to me as motion control related.

---

So the ryujinx that *was* working with motion controls was also on nixos ran via `steam-run`?
I wonder what is different about the SDL2 it's getting from `steam-run` vs the one that comes wrapped with `ryujinx` :thinking:
