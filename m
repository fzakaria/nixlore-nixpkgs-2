From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volk: fix build for apple silicon
Date: Wed, 16 Feb 2022 19:39:55 +0000
Message-ID: <160152.c1042094393@nixpkgs.nixlore.dev>
In-Reply-To: <160152@nixpkgs.nixlore.dev>
References: <160152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160152#issuecomment-1042094393
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI Volk 2.5.1 was recently released that allows for either an external `cpu_features` or the internal version, updated so-as to not require this patch. I don't know what version of `cpu_features` is provided in NixOS, but if it's recent enough to support M1 / ARM64 then update Volk to the current release & use the external `cpu_features`. I have not updated Volk in MacPorts yet due to my heavy workload. I hope to get it in the next week or so.

@hexagonal-sun or @michaelld , could either of you check whether the volk from https://github.com/NixOS/nixpkgs/pull/160121 passes a build at your M1 computers? I noticed that even with volk 2.5.1 the build fails according to ofborg. If I understand correctly, you are saying that I shouldn't apply the patch? Or should we package cpu-features and only then it will be fixed? You are welcome to send a PR to my `doronbehar:pkg/gnuradio/update` branch.
