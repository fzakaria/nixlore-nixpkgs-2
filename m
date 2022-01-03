From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpulseaudio: fix aarch64-darwin build
Date: Mon, 03 Jan 2022 02:36:09 +0000
Message-ID: <153220.c1003840062@nixpkgs.nixlore.dev>
In-Reply-To: <153220@nixpkgs.nixlore.dev>
References: <153220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153220#issuecomment-1003840062
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, this looks good to me.

I think pulseaudio (with `useSystemd` and `bluetoothSupport` disabled) does not build on x86_64-darwin currently. libpulseaudio builds on x86_64-darwin and aarch64-darwin according to build result from the previous PR.
