From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Thu, 13 Oct 2022 16:37:41 +0000
Message-ID: <102547.c1277892311@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-1277892311
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also disable acp to avoid HDMI output to disappear when my monitor goes idle. Without this, default output device changes to built-in audio not connected to anything or if I disable built-in audio in UEFI setitngs, audio becomes choppy as the ALSA driver seem to not to handle pipewire's suspend well.
