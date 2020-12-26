From: "pushqrdx" <pushqrdx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Sat, 26 Dec 2020 17:25:10 +0000
Message-ID: <102547.c751377102@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-751377102
X-GitHub-Login: pushqrdx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just updated to the latest nixos unstable (before i had almost perfectly working pipewire aside from a couple of annoyances) now i have completely broken audio, alsamixer throws this. I'd really appreciate someone's help with this
```
[W][000000128.554552][ctl_pipewire.c:1105 on_core_error()] alsa-plugin 0x2177300: error id:5 seq:21 res:-2 (No such file or directory): enum params id:13 (Spa:Enum:ParamId:Route) failed
```

And audio (if it comes out) is completely distorted and from the left channel only
