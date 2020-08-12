From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PulseAudio fails to start on nixos-unstable with linuxPackages_latest.
Date: Wed, 12 Aug 2020 21:59:10 +0000
Message-ID: <95243.c673131406@nixpkgs.nixlore.dev>
In-Reply-To: <95243@nixpkgs.nixlore.dev>
References: <95243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95243#issuecomment-673131406
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can confirm pulseaudio issues as well. 

Generally I need to kill all pulseaudio process (There's usually 3 of them `pulseaudio --start`), and then do `pulseaudio --start` to get it to work normally.
