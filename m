From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Sat, 24 Apr 2021 14:09:02 +0000
Message-ID: <102547.c826098751@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-826098751
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correction to the wiki since I don't think I have an account there: there *are* module options for the media session config files (mentioned near the end of the OP): 
`services.pipewire.media-session.config.$basename` so for the example on the wiki it would be `services.pipewire.media-session.config.alsa-monitor = {};`
