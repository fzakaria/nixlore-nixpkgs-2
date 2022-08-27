From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plex: specify PIDFile in systemd service
Date: Sat, 27 Aug 2022 19:26:57 +0000
Message-ID: <188513.c1229251878@nixpkgs.nixlore.dev>
In-Reply-To: <188513@nixpkgs.nixlore.dev>
References: <188513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188513#issuecomment-1229251878
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sciencentistguy I think Plex doesn't refuse to start because the pid file exsists but it refuses to start because a process with the same PID is already running. See https://github.com/NixOS/nixpkgs/pull/187344 for details.
