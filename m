From: "maxhille" <maxhille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: add pipewire client library
Date: Tue, 27 Apr 2021 15:02:51 +0000
Message-ID: <115959.c827677218@nixpkgs.nixlore.dev>
In-Reply-To: <115959@nixpkgs.nixlore.dev>
References: <115959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115959#issuecomment-827677218
X-GitHub-Login: maxhille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Answering my own question: Probably not until Brave is based on Chromium 90, since Chromium 89 can use PipeWire 0.3 but does not use it by default yet.

We seem to be at Chromium 90+ by now. I changed the lib import to just `pipewire` (vs `pipewire_0_2`) and it worked. Unfortunately stuff outside this scope is broken at the moment so your mileage may vary (see https://github.com/NixOS/nixpkgs/issues/91218).
