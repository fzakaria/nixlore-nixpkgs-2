From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: fix error output
Date: Sat, 12 Feb 2022 05:29:36 +0000
Message-ID: <155054.c1037001691@nixpkgs.nixlore.dev>
In-Reply-To: <155054@nixpkgs.nixlore.dev>
References: <155054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155054#issuecomment-1037001691
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It sounds like y'all already know, but this change masks the underlying OSError (in my case, it was ENOSPACE).
