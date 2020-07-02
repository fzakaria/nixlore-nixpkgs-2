From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam crashes immediately after startup
Date: Thu, 02 Jul 2020 11:09:12 +0000
Message-ID: <91349.c652942660@nixpkgs.nixlore.dev>
In-Reply-To: <91349@nixpkgs.nixlore.dev>
References: <91349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91349#issuecomment-652942660
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have `XMonad` and `WireGuard` over WiFi on my laptop and am seeing the same issue. The interesting part is, that whenever steam gets past the login/loading screen the whole X11 session freezes in a way, that I can't even switch to the TTYs. But pressing the power-button works just fine and systemd shuts the system down in the regular manner. I don't have a second machine at hand, to test more thoroughly over SSH though.
