From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sound often muted on gnome+pipewire
Date: Sat, 07 Jan 2023 10:17:25 +0000
Message-ID: <209155.c1374432229@nixpkgs.nixlore.dev>
In-Reply-To: <209155@nixpkgs.nixlore.dev>
References: <209155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209155#issuecomment-1374432229
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having the same issue with latest nixos-unstable (latest commit https://github.com/NixOS/nixpkgs/commit/a518c77148585023ff56022f09c4b2c418a51ef5)

Sound works after (re)starting pipewire, but randomly stops working. As long as the application producing sound doesn't stops/pauses, there is sound, but it randomly stops when I switch between applications. There is no sound, but pavucontrol doesn't report any output device as muted.

In my case, I only have pulse support enabled (no jack nor alsa), and I use Sway (no gnome)

With latest nixos 22.05 I don't see the error, but I can reproduce it with some of previous versions in the 22.11 branch.
