From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: wayland support
Date: Fri, 03 Mar 2023 10:44:54 +0000
Message-ID: <219242.c1453328437@nixpkgs.nixlore.dev>
In-Reply-To: <219242@nixpkgs.nixlore.dev>
References: <219242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219242#issuecomment-1453328437
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error it thorws without the patch is:
```
** (wireshark:31859) 10:38:21.859847 [GUI WARNING] -- Could not find the Qt platform plugin "wayland" in ""
 ** (wireshark:31859) 10:38:21.859926 [GUI ERROR] -- This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.

[1]    31859 IOT instruction (core dumped)  ./bin/wireshark
```
And yes the size stays the same.
