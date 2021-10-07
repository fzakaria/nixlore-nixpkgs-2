From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Thu, 07 Oct 2021 20:54:09 +0000
Message-ID: <102547.c938148270@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-938148270
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those who land here searching: bluetooth mSBC is broken [on some kernel versions](https://gitlab.freedesktop.org/pipewire/pipewire/-/issues/1366), and notably it broke for me on nixos-21.05 with some recent channels. This has been fixed in 5.10.62 (and 5.13.14, 5.14.1, 5.15-rc) so newer versions should be fine, I'll confirm that when I have some time.
