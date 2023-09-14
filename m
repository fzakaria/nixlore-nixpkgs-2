From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CVE-2023-4863 (libwebp heap buffer overflow) tracking
Date: Thu, 14 Sep 2023 17:14:31 +0000
Message-ID: <254798.c1719845171@nixpkgs.nixlore.dev>
In-Reply-To: <254798@nixpkgs.nixlore.dev>
References: <254798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254798#issuecomment-1719845171
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked more into .NET apps that depend on Avalonia and I've also confirmed these vendor libwebp (all via `libSkiaSharp.{so,dll,dylib}`). I've not confirmed that any of them use the vulnerable version directly, but it seems highly likely they do given a new SkiaSharp release has still not been made since the release of the CVE fix:
* BeatSaberModManager
* alttpr-opentracker
* avalonia-ilspy
* denaro
* galaxy-buds-client
* git-credential-manager
* jellyfin
* mission-planner
* mqttmultimeter
* ryujinx
* scarab
* space-station-14-launcher
* wasabiwallet
