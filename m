From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore: 3.6.2 -> 4.0.1
Date: Sun, 01 Jan 2023 16:41:24 +0000
Message-ID: <206559.c1368483153@nixpkgs.nixlore.dev>
In-Reply-To: <206559@nixpkgs.nixlore.dev>
References: <206559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206559#issuecomment-1368483153
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've tried this. While the editing works fine, I can't seem to play any sound.

I can't reproduce this issue.. Maybe `pipewire` is missing in your environment, and on my system I use Gnome with pipewire enabled so that's why I don't experience this issue? You can also try to add `pipewire` to your `buildInputs` and see if it helps..
