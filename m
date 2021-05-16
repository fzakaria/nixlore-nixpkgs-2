From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (nixos/systemd): Add Persistent for services.
Date: Sun, 16 May 2021 12:58:41 +0000
Message-ID: <123158.c841813600@nixpkgs.nixlore.dev>
In-Reply-To: <123158@nixpkgs.nixlore.dev>
References: <123158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123158#issuecomment-841813600
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not opposed to this change, but I'm not sure I see the value. I would have assumed this value is intended to be directly used by sysadmins for their own systemd units (presumably for discoverability, let people know this option exists, because it is a common problem to solve), but you explicitly mention other NixOS services utilizing this. Since other NixOS services often write their own systemd units I think it makes sense that NixOS developers likely know this systemd option exists already and there isn't much value.

Just my thoughts, at least.

cc @NixOS/systemd
