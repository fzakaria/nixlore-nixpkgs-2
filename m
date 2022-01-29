From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsa-lib: 1.2.5.1 -> 1.2.6.1
Date: Sat, 29 Jan 2022 21:46:49 +0000
Message-ID: <154276.c1024992370@nixpkgs.nixlore.dev>
In-Reply-To: <154276@nixpkgs.nixlore.dev>
References: <154276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154276#issuecomment-1024992370
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ivanbrennan In the past 32-bit applications were much more common, and so were applications that directly interfaced with ALSA. This isn't true anymore, not to mention we have PipeWire now. I don't think it's a common use case anymore. The only scenario I can think of where this is *still* relevant is Steam with proprietary old 32-bit games that use ALSA directly, but you can just switch to PipeWire for that! Perhaps that's just something we should note in the release notes for the next NixOS release. What I don't understand is, why was this patch needed in the first place? Why do the other distros not need to do this?
