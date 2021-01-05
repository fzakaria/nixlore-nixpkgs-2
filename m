From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Tue, 05 Jan 2021 09:30:22 +0000
Message-ID: <102547.c754518746@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-754518746
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For some reason I have neither `pipewire-pulse` nor `pulse-bridge` in my path with pipewire installed

```
   ps aux | grep pipewire-pulse
ilya      1125  0.0  0.3  96388 18744 ?        Ssl  12:30   0:00 /nix/store/pl34m73jxmy2h495a8xfbc1pc82crmy5-pipewire-0.3.18-pulse/bin/pipewire-pulse
ilya      5624  0.0  0.0   6452  2240 pts/0    S+   13:29   0:00 /nix/store/134fdr0yrl4wgrrasxn9d3s8vzcm5lxq-gnugrep-3.6/bin/grep --color=auto pipewire-pulse
```
