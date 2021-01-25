From: "tadeokondrak" <tadeokondrak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vapoursynth: add withPlugins interface
Date: Mon, 25 Jan 2021 19:25:28 +0000
Message-ID: <110365.c767055144@nixpkgs.nixlore.dev>
In-Reply-To: <110365@nixpkgs.nixlore.dev>
References: <110365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110365#issuecomment-767055144
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's my attempt at this which I think is more reliable, because it modifies VapourSynth's shared library:

https://github.com/tadeokondrak/nixpkgs/commit/1f00195d337fc330469f8b54c5f3c64b5480b689

I also changed VSEdit to allow adding plugins without rebuilding:

https://github.com/tadeokondrak/nixpkgs/commit/d35511d82ab07cf1d5f22a62b76061c9cfc2e6f1
