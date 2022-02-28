From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin: deprecate phases
Date: Mon, 28 Feb 2022 18:54:00 +0000
Message-ID: <161270.c1054562558@nixpkgs.nixlore.dev>
In-Reply-To: <161270@nixpkgs.nixlore.dev>
References: <161270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161270#issuecomment-1054562558
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Stunkymonkey, any speedups are definitely welcome. It's just that the x86_64-darwin infra always has a hard time catching up with large rebuilds, and this is basically as fundamental as it gets for Darwin but a small change overall. So it would be nice if other changes could be grouped. I have something (#162255) in the works that would cause  a stdenv rebuild too, for example.
