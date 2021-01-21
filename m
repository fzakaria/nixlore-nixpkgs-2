From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: 0.3.18 -> 0.3.19
Date: Thu, 21 Jan 2021 17:48:50 +0000
Message-ID: <110255.c764824916@nixpkgs.nixlore.dev>
In-Reply-To: <110255@nixpkgs.nixlore.dev>
References: <110255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110255#issuecomment-764824916
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additionally [0.3.20](https://gitlab.freedesktop.org/pipewire/pipewire/-/releases/0.3.20) is now out, improving bluetooth and resampling (and with that, timestamps) it seems. Maybe this'll fix some cases of weird samplerate mismatches I've had when opening audacity while something else is playing, as well as occasional *massive* output latency in mumble the cause of which I never managed to pinpoint for certain. I'll try to give it a stab over the weekend unless someone else beats me to it.
