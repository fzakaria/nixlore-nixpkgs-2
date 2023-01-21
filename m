From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore: 3.6.2 -> 4.0.1
Date: Sat, 21 Jan 2023 01:23:22 +0000
Message-ID: <206559.c1399125862@nixpkgs.nixlore.dev>
In-Reply-To: <206559@nixpkgs.nixlore.dev>
References: <206559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206559#issuecomment-1399125862
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@turion Appologies, I got busy with life stuff. I've verified again with this PR as-is and with my `alsa-pipe` replacement and neither can find any audio device, even if I kill all `.config/MuseScore` files. Same library lookup fails.
I'll try to dig into how this lookup actually works this weekend.
(Also just checked 4.0.1 and it's got the same problem)
