From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] unbound refactor the unit & add systemd support
Date: Tue, 10 Nov 2020 12:59:50 +0000
Message-ID: <101218.c724686193@nixpkgs.nixlore.dev>
In-Reply-To: <101218@nixpkgs.nixlore.dev>
References: <101218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101218#issuecomment-724686193
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12:02 09.11.20, Henri Menke wrote:
> Backport to 20.09?

While I would like that I think we should not. The API did not really
change but the implementation did change. Anyone upgrading their 20.09
system would not expect such a "breaking" change that required lengthy
description in the changelog (for 21.03).
