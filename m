From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plex: specify PIDFile in systemd service
Date: Sat, 27 Aug 2022 21:16:06 +0000
Message-ID: <188513.c1229268642@nixpkgs.nixlore.dev>
In-Reply-To: <188513@nixpkgs.nixlore.dev>
References: <188513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188513#issuecomment-1229268642
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sciencentistguy Just to be sure the PID namespace issue (or similar) isn't occurring again, if you don't include the PIDFile option, what does the PID file contain when you restart the service (and it fails), and can you make sure a process with that ID is actually running?
