From: "ivanbrennan" <ivanbrennan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsa-lib: 1.2.5.1 -> 1.2.6.1
Date: Sat, 29 Jan 2022 21:38:51 +0000
Message-ID: <154276.c1024991188@nixpkgs.nixlore.dev>
In-Reply-To: <154276@nixpkgs.nixlore.dev>
References: <154276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154276#issuecomment-1024991188
X-GitHub-Login: ivanbrennan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We don't need to support 32-bit ALSA apps going through PulseAudio. It's a niche use case when you could just use Pipewire. I propose just fixing the PulseAudio module not to make use of that functionality.

@L-as That sounds like a reasonable stance to me if it's an unusual use-case. I don't know much about how audio works, is this a use-case that was more common in the past?
