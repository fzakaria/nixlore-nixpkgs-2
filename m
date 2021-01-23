From: "ilian" <ilian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper: mark audio backend libs as optional, add missing plugin libs
Date: Sat, 23 Jan 2021 12:51:09 +0000
Message-ID: <110582.c765982286@nixpkgs.nixlore.dev>
In-Reply-To: <110582@nixpkgs.nixlore.dev>
References: <110582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110582#issuecomment-765982286
X-GitHub-Login: ilian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The JACK and PulseAudio audio backends are optional. This change allows users to enable or disable support for them.
> 
> Is there a compelling reason to disable them? Options which serve no real benefit should be avoided.

Adding such an option might be useful to avoid having to include PulseAudio and JACK on a system where reaper exclusively manages the audio device through ALSA.
