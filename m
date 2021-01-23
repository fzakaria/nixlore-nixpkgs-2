From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper: mark audio backend libs as optional, add missing plugin libs
Date: Sat, 23 Jan 2021 22:03:55 +0000
Message-ID: <110582.c766186629@nixpkgs.nixlore.dev>
In-Reply-To: <110582@nixpkgs.nixlore.dev>
References: <110582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110582#issuecomment-766186629
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't see why we should add an option for only one of the two backends that are marked as optional in the readme-linux.txt inside the binary tarball.


Because we do not follow those upstream recommendations all the time. Usually nixpkgs packages are build with all available options if they work together and there is no other compelling reason to disable them. Incase of qemu there is a full packages with almost all options and a slim one with only the most necessary options for tests IIRC.

> I think the jackSupport and pulseaudioSupport options make most sense to me instead of inverting the option since it is consistent with many existing packages that use JACK or PulseAudio. Examples include:

Okay then we leave them like this.
