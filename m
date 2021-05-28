From: "sandydoo" <sandydoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vapoursynth: load default VapourSynth plugins
Date: Fri, 28 May 2021 22:38:30 +0000
Message-ID: <124689.c850706825@nixpkgs.nixlore.dev>
In-Reply-To: <124689@nixpkgs.nixlore.dev>
References: <124689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124689#issuecomment-850706825
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, @tadeokondrak. I assume you mean vapoursynth should be loading them even without the plugin system. Perhaps, a matter of configuring the `libdir`? It looks like the included plugins weren’t being loaded in R49 either.

For some background, I've been trying out the new plugin system here https://github.com/sandydoo/vapoursynth-on-nix. The plugins themselves require a bit of “massaging”, but the plugin system works like a charm!
