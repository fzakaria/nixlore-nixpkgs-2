From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: 0.3.13 -> 0.3.15
Date: Thu, 05 Nov 2020 09:09:07 +0000
Message-ID: <102514.c722245623@nixpkgs.nixlore.dev>
In-Reply-To: <102514@nixpkgs.nixlore.dev>
References: <102514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102514#issuecomment-722245623
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pipewire is required for screencasting on Wayland so we cannot just make it mutually exclusive with Pulseaudio. We would need to enable it in module as described [above](https://github.com/NixOS/nixpkgs/pull/102514#issuecomment-720943712) but yeah, this is probably too much for now.
