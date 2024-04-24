From: "Schmiggolas" <Schmiggolas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire doesn't load correct default configuration
Date: Wed, 24 Apr 2024 21:01:19 +0000
Message-ID: <180983.c2075833198@nixpkgs.nixlore.dev>
In-Reply-To: <180983@nixpkgs.nixlore.dev>
References: <180983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180983#issuecomment-2075833198
X-GitHub-Login: Schmiggolas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm facing this exact behaviour when trying to use my SoundBlaster Z. When I use my onboard sound everything works out fine, but for some reason the "Front" channel for the SBZ is always muted by default after every reboot, even after changing it and using `alsactl store` to write the file to disk.
