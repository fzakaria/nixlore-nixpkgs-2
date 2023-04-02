From: "rgrunbla" <rgrunbla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ciscoPacketTracer8: 8.2.0 -> 8.2.1
Date: Sun, 02 Apr 2023 17:40:48 +0000
Message-ID: <224367.c1493399732@nixpkgs.nixlore.dev>
In-Reply-To: <224367@nixpkgs.nixlore.dev>
References: <224367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224367#issuecomment-1493399732
X-GitHub-Login: rgrunbla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems it builds here, but it does not work in sway. 

```
[nix-shell:~/.cache/nixpkgs-review/pr-224367-1]$ packettracer8
Fatal: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: linuxfb, xcb.
```

Therefore, I cannot really test the package (i'm on nixos 22.11).
