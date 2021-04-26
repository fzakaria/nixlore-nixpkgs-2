From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/home-assistant: harden systemd service
Date: Mon, 26 Apr 2021 00:09:40 +0000
Message-ID: <120526.c826420268@nixpkgs.nixlore.dev>
In-Reply-To: <120526@nixpkgs.nixlore.dev>
References: <120526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120526#issuecomment-826420268
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also gave PrivateUsers a shot, though I could imagine that to be breaking things, like file permissions here and there.

Yeah, so this broke privilege elevation through capabilities. Let's leave this out for now.
