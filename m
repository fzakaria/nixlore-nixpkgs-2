From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: start app in background
Date: Wed, 04 Jan 2023 02:27:19 +0000
Message-ID: <208948.r1235292777@nixpkgs.nixlore.dev>
In-Reply-To: <208948@nixpkgs.nixlore.dev>
References: <208948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208948#pullrequestreview-1235292777
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am mixed on this one, I am pretty sure the signal authors have left this as a beta feature intentionally, and that is probably the right place to take this discussion up. I have been using the "start in tray" feature for a while, but it is gated by an off by default flag in the settings menu.

also, I will note that while this worked fine on xorg, wayland does not launch signal when you click the icon, at least with sway, having signal start in the tray by default actually makes it unusable.
