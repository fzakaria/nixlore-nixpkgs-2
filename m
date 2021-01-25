From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vapoursynth: add withPlugins interface
Date: Mon, 25 Jan 2021 21:55:00 +0000
Message-ID: <110365.c767137641@nixpkgs.nixlore.dev>
In-Reply-To: <110365@nixpkgs.nixlore.dev>
References: <110365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110365#issuecomment-767137641
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here's my attempt at this which I think is more reliable, because it modifies VapourSynth's shared library:

Indeed, but it's more complex: I don't think I can review this.

Anyway, since plugins path can be configured via `SystemPluginDir`, would it be possible to patch vapoursynth to load a custom generated vapoursynth.conf that points to $out? This would not require an environment variable or adding new code.
