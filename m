From: "RocketPuppy" <RocketPuppy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add dunst service
Date: Sun, 07 Feb 2021 00:56:05 +0000
Message-ID: <112100.c774568641@nixpkgs.nixlore.dev>
In-Reply-To: <112100@nixpkgs.nixlore.dev>
References: <112100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112100#issuecomment-774568641
X-GitHub-Login: RocketPuppy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't look like dunst provides any way to reload the configuration of a running process, and even if it did `systemd daemon-reload` doesn't seem to trigger the ExecReload line. So for now I'll guess I'll just live with the status quo that user services aren't restarted when nixos-rebuild is run. I'm satisfied with this as is.
