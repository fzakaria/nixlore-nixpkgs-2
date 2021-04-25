From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/home-assistant: harden systemd service
Date: Sun, 25 Apr 2021 19:04:05 +0000
Message-ID: <120526.c826373389@nixpkgs.nixlore.dev>
In-Reply-To: <120526@nixpkgs.nixlore.dev>
References: <120526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120526#issuecomment-826373389
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guessed as much from the call trace up here https://github.com/NixOS/nixpkgs/pull/120526#issuecomment-826359009. <s>People I talked to about this said it was something specific about how Fortran allocates memory. I have no expertise here.</s>

Yeah, it is about dynamically allocating memory, no clue then why the dynamic linker didn't explode.
