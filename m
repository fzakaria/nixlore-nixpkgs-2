From: "marte26" <marte26@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-screenaudio: init at 1.9.2
Date: Sat, 09 Sep 2023 22:58:24 +0000
Message-ID: <249670.c1712657653@nixpkgs.nixlore.dev>
In-Reply-To: <249670@nixpkgs.nixlore.dev>
References: <249670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249670#issuecomment-1712657653
X-GitHub-Login: marte26
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I'm currently trying discord-screenaudio on my NixOS install (nixpkgs-unstable) but I get this error:
`[642999:642999:0910/004959.994352:ERROR:base_capturer_pipewire.cc(279)] Failed to load the PipeWire library and symbols.`
The stream starts for a moment and then stops again by itself.
If you think it's an upstream issue I'll write there.

PS: I also get this error: 
`[643036:61:0910/004957.374160:ERROR:audio_rtp_receiver.cc(90)] AudioRtpReceiver::OnSetVolume: No audio channel exists.`
But I don't think it's related because it appears well before I try to start streaming.
