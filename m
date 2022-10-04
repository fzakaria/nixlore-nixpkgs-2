From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: drop warnings to improve evaluation time
Date: Tue, 04 Oct 2022 08:06:30 +0000
Message-ID: <193706.c1266558502@nixpkgs.nixlore.dev>
In-Reply-To: <193706@nixpkgs.nixlore.dev>
References: <193706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193706#issuecomment-1266558502
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, that sounds to me like it is run a bunch of times.

What happens if you move it into a `let`-block at the beginning of the file?
