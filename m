From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] laminar: 0.8 -> 1.0
Date: Thu, 11 Feb 2021 08:15:16 +0000
Message-ID: <108334.c777268716@nixpkgs.nixlore.dev>
In-Reply-To: <108334@nixpkgs.nixlore.dev>
References: <108334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108334#issuecomment-777268716
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should just remove that upstream systemd unit entirely. There is almost no point in having it in the package as the file doesn't work without spilling files into hardcoded locations (that we have to infer from the upstream unit). We should be fully declarative and just write the units ourselvs.
