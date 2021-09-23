From: "iclanzan" <iclanzan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Roc Toolkit
Date: Thu, 23 Sep 2021 17:54:25 +0000
Message-ID: <129567.c926030824@nixpkgs.nixlore.dev>
In-Reply-To: <129567@nixpkgs.nixlore.dev>
References: <129567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129567#issuecomment-926030824
X-GitHub-Login: iclanzan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you provide an example please? roc-toolkit doesn't seem to contain pulseaudio modules

I used `roc-send -d pulseaudio` and `roc-recv -d pulseaudio` as per the examples at [roc-send](https://roc-streaming.org/toolkit/docs/manuals/roc_send.html) and [roc-recv](https://roc-streaming.org/toolkit/docs/manuals/roc_recv.html).

> pipewire still relies on all the dependency modules being listed first in the config file so the roc module should be listed near the end, definitely after libpipewire-module-protocol-native.

I didn’t realize the order mattered. I’ll experiment some more and report back.

> if you only add the roc module to your nixos config it won't work as that replaces the entire array from the config file.

Yup, I had included all modules as they appeared in the original derivation.
