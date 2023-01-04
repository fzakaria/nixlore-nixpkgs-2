From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: start app in background
Date: Wed, 04 Jan 2023 08:34:44 +0000
Message-ID: <208948.c1370619207@nixpkgs.nixlore.dev>
In-Reply-To: <208948@nixpkgs.nixlore.dev>
References: <208948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208948#issuecomment-1370619207
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you would like to enable the "minimise to dock" configuration option in the standard build, why not do that, instead of modifying a default that cannot be changed by a user? I would wager there is an `ifndef prod` we can patch out.

but I would also caution you that the cleanest option may just be to use the signal-desktop-beta, if you want unreleased features. any modifications we downstream will make maintenance harder, and could lead to crashes and instability.

to your question, I use signal-desktop-beta (I did the legwork of packaging it), with sway on wayland, in nixos. are there any more specifics that would help you?
