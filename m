From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Sat, 11 Dec 2021 04:06:33 +0000
Message-ID: <102547.c991446541@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-991446541
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have an interesting problem with pipewire (started via user-systemd) which is basically just a bit annoying that if the first program audio program that is started is using JACK (and not pulseaudio), then it can't find any outputs. Restarting the program (and thus reconnecting to pipewire) helps.
