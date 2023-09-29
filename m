From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uiua: init at unstable-2023-09-28
Date: Fri, 29 Sep 2023 03:23:24 +0000
Message-ID: <257673.c1740257324@nixpkgs.nixlore.dev>
In-Reply-To: <257673@nixpkgs.nixlore.dev>
References: <257673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257673#issuecomment-1740257324
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did some testing, and it turns out you only need alsa-lib in buildInputs

Ahh nice, thanks, then we can throw out `udev`.

> Also, I don't really know what the right name for a flag like this should be. The linked derivation used `enableSound` but I think `enableAudio` or `audioSupport` would also be correct.

I personally prefer `audioSupport` over `enable sound`. The term `enable sound` seems like it automatically produces sound, while `audioSupport` suggests it provides the capability to produce sound.
