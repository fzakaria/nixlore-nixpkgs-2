From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Mycroft
Date: Fri, 04 Mar 2022 22:42:26 +0000
Message-ID: <161596.c1059584251@nixpkgs.nixlore.dev>
In-Reply-To: <161596@nixpkgs.nixlore.dev>
References: <161596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161596#issuecomment-1059584251
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 > do you know the situation with [Porcupine](https://github.com/Picovoice/porcupine)? the repo license is apache2, but the website lists pricing. is it fully usable as free software?

It's not free software, but precise eats up a lot of CPU, also just stopped working for me recently and depends on an old tensorflow version that would be painful to package, since it no longer builds. Wake-work detection is a crucial part of the voice assistant. If it does not work well, your voice assistant will randomly be triggered and is annoying. If there was an acceptable alternative to porcupine, I would definitely use it, but at least porcupine works offline.
